From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add 6 vscode extensions
Date: Sat, 22 Apr 2023 16:35:17 +0000
Message-ID: <227581.rc1174436217@nixpkgs.nixlore.dev>
In-Reply-To: <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev> <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581#discussion_r1174436217
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -412,6 +412,22 @@ let
> [...]
> +      ban.spellright = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          publisher = "ban";
> +          name = "spellright";
> +          version = "3.0.112";
> +          sha256 = "sha256-79Yg4I0OkfG7PaDYnTA8HK8jrSxre4FGriq0Baiq7wA=";
> +        };
> +        meta = {

Missing description
