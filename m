From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vscode-extensions: clean up
Date: Sun, 16 Apr 2023 12:21:12 +0000
Message-ID: <223434.rc1167893088@nixpkgs.nixlore.dev>
In-Reply-To: <223434.patch.11df65743da9@nixpkgs.nixlore.dev>
References: <223434@nixpkgs.nixlore.dev> <223434.patch.11df65743da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223434#discussion_r1167893088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -634,18 +634,6 @@ let
>          };
>        };
>  
> -      coenraads.bracket-pair-colorizer-2 = buildVscodeMarketplaceExtension {

this is also missing an alias
