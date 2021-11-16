From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Tue, 16 Nov 2021 00:47:38 +0000
Message-ID: <145778.rc749812105@nixpkgs.nixlore.dev>
In-Reply-To: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r749812105
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,85 @@
> [...]
> +
> +  jna = fetchurl {
> +    name = "jna-5.8.0.zip";
> +    url = "https://github.com/java-native-access/jna/archive/5.8.0.zip";
> +    sha256 = "7cRkkxyo2Ld19Nif8oWceITt7dYMUnQlrs0R5e0AmPE=";
> +  };
> +
> +  gluon = fetchurl {

~~Is there a reason this cannot use the nixpkgs `openjfx` packages [here](https://github.com/NixOS/nixpkgs/tree/nixos-21.05/pkgs/development/compilers/openjdk/openjfx)?~~

Version required by Processing 4 is not available through nixpkgs.
