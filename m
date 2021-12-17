From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvisor does not build
Date: Fri, 17 Dec 2021 15:10:02 +0000
Message-ID: <123785.c996795474@nixpkgs.nixlore.dev>
In-Reply-To: <123785@nixpkgs.nixlore.dev>
References: <123785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123785#issuecomment-996795474
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, I don't know if this is still a problem or not. The package is now built with Bazel rather than Go, so it's possible it could be fixed.

Looking at your error message, the problem was that the go 1.14 package could not be build, which is a dependency of gvisor.

gvisor has been build with Bazel since the its initial inclusion to nixpkgs and the package just builds fine on Hydra. Whatever the problem was, it seems to be gone...
