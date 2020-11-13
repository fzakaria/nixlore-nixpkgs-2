From: "Donaim" <Donaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyclone-scheme: include binutils and libck
Date: Fri, 13 Nov 2020 15:58:21 +0000
Message-ID: <103700.c726844457@nixpkgs.nixlore.dev>
In-Reply-To: <103700@nixpkgs.nixlore.dev>
References: <103700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103700#issuecomment-726844457
X-GitHub-Login: Donaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cyclone` executable is definitely linked correctly (tested with `ldd`), but I think that `libck` needs to be available after the build of derivation as well because it is used by `cyclone` during compilation of `test.scm`
