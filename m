From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch fails to build on darwin
Date: Mon, 03 Aug 2020 23:32:44 +0000
Message-ID: <94241.c668290574@nixpkgs.nixlore.dev>
In-Reply-To: <94241@nixpkgs.nixlore.dev>
References: <94241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94241#issuecomment-668290574
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't run OSX (the contribution was by @tscholak) but I imagine that these can be removed since, IIRC, the lib names had changed. This `postFixup` is just to get access to library files for downstream projects like hasktorch.

Probably you can keep these lines: https://github.com/NixOS/nixpkgs/blob/c67ba72dd837320da7078df6fe354e4639cdf76c/pkgs/development/python-modules/pytorch/default.nix#L251-L253
