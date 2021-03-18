From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined variable 'isPath' in pkgs/build-support/coq/meta-fetch/default.nix
Date: Thu, 18 Mar 2021 10:46:49 +0000
Message-ID: <116670.c801820921@nixpkgs.nixlore.dev>
In-Reply-To: <116670@nixpkgs.nixlore.dev>
References: <116670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116670#issuecomment-801820921
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I'll take further steps later on to get it merged.

BTW out of curiosity what is the result of 
```bash
nix eval '({x}: let x.y = true; in with x; y) {x.y = false;}'
```
with your version of nix?
