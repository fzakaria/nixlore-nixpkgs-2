From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.Ionide.Ionide-fsharp: init at 5.5.5
Date: Thu, 17 Jun 2021 12:07:05 +0000
Message-ID: <127174.rc653501573@nixpkgs.nixlore.dev>
In-Reply-To: <127174.rc653221347@nixpkgs.nixlore.dev>
References: <127174@nixpkgs.nixlore.dev> <127174.rc653221347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127174#discussion_r653501573
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -653,6 +653,23 @@ let
>          };
>        };
>  
> +      Ionide.Ionide-fsharp = buildVscodeMarketplaceExtension {

It should be fixed now. Thanks!
