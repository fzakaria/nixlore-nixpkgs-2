From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined variable 'isPath' in pkgs/build-support/coq/meta-fetch/default.nix
Date: Thu, 18 Mar 2021 17:26:25 +0000
Message-ID: <116670.c802144810@nixpkgs.nixlore.dev>
In-Reply-To: <116670@nixpkgs.nixlore.dev>
References: <116670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116670#issuecomment-802144810
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix --version
nix (Nix) 2.2.2
$ nix eval '({x}: let x.y = true; in with x; y) {x.y = false;}'
true
```
