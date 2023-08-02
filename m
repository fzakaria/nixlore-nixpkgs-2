From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm-corners: init at unstable-2023-02-17
Date: Wed, 02 Aug 2023 17:18:30 +0000
Message-ID: <246809.rc1282209002@nixpkgs.nixlore.dev>
In-Reply-To: <246809.rc1282201180@nixpkgs.nixlore.dev>
References: <246809@nixpkgs.nixlore.dev> <246809.rc1282201180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246809#discussion_r1282209002
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm-corners/default.nix b/pkgs/data/themes/catppuccin-sddm-corners/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs:
> +{
> +  pname = "catppuccin-sddm-corners";
> +  version = "unstable-2023-02-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "khaneliman";
> +    repo = "${finalAttrs.pname}";

Sounds good, i'll update my other PR's with that change, too.
