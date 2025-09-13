From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfred-launcher: init at 5.1.4_2195
Date: Sat, 13 Sep 2025 18:22:36 +0000
Message-ID: <242079.rc2346884779@nixpkgs.nixlore.dev>
In-Reply-To: <242079.patch.baba2931e6b9@nixpkgs.nixlore.dev>
References: <242079@nixpkgs.nixlore.dev> <242079.patch.baba2931e6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242079#discussion_r2346884779
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alfred-launcher/package.nix b/pkgs/by-name/al/alfred-launcher/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, stdenvNoCC
> +, fetchurl
> +, undmg
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "alfred-launcher";
> +  version = "5.1.4_2195";

https://cachefly.alfredapp.com/Alfred_5.6.2_2296.dmg
