From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.6.0
Date: Wed, 17 Feb 2021 16:11:28 +0000
Message-ID: <113409.c780667099@nixpkgs.nixlore.dev>
In-Reply-To: <113409@nixpkgs.nixlore.dev>
References: <113409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113409#issuecomment-780667099
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113409` at 35cb37f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vscode-extensions.hashicorp.terraform <https://gist.github.com/35a11cb7fa9054203a992b2ec166eebf>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/terraform/default.nix:21:3:
```
   |
21 |   meta = with lib; { 
   |   ^
```
