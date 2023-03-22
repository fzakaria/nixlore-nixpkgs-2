From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Wed, 22 Mar 2023 04:36:20 +0000
Message-ID: <222155.rc1144220036@nixpkgs.nixlore.dev>
In-Reply-To: <222155.rc1144094747@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.rc1144094747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1144220036
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flakeModule.nix b/flakeModule.nix
> @@ -0,0 +1,51 @@
> [...]
> +    options = {
> +      overlays = mkOption {
> +        type = listOf nixpkgsOverlaySubmodule;
> +        description = "Nixpkgs overlays";
> +        default = [ ];
> +      };
> +
> +      output = mkOption {

funny I commited this before reading your comment!
