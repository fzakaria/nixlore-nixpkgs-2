From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Sat, 13 Nov 2021 18:21:52 +0000
Message-ID: <145778.rc748750683@nixpkgs.nixlore.dev>
In-Reply-To: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r748750683
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +
> +  batik = fetchurl {
> +    name = "batik-bin-1.14.zip";
> +    url = "https://archive.apache.org/dist/xmlgraphics/batik/binaries/batik-bin-1.14.zip";
> +    sha256 = "vNYa4jW7QSPucGHKFWmLI2eTOnRYfmzDNzUiwmzCX28=";
> +  };
>  
> +  ffmpeg = fetchurl {

Why can we not use the ffmpeg that nixpkgs has?
