From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Tue, 27 Oct 2020 16:38:37 +0000
Message-ID: <97479.c717371237@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-717371237
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have our first 20.09 stable evaluation completed: https://hydra.nixos.org/build/129285763. Thus this should be closed.

Fixing broken packages will always be possible throughout the lifetime of the 20.09 release. However, you may need to remove the `broken = true;` attr on the package.
