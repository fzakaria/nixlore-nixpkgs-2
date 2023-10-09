From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-bat: init at unstable-2022-11-10
Date: Mon, 09 Oct 2023 02:58:48 +0000
Message-ID: <259511.rc1349830714@nixpkgs.nixlore.dev>
In-Reply-To: <259511.rc1349829396@nixpkgs.nixlore.dev>
References: <259511@nixpkgs.nixlore.dev> <259511.rc1349829396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259511#discussion_r1349830714
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-bat/default.nix b/pkgs/data/themes/catppuccin-bat/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +  pname = "catppuccin-bat";
> +  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
> +in
> +lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
> +
> +  stdenvNoCC.mkDerivation
> +{

Sorry, my nixpkgs-fmt kept making that change on me... i thought it preferred it this way too before.
