From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 03:42:42 +0000
Message-ID: <182405.rc928072740@nixpkgs.nixlore.dev>
In-Reply-To: <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928072740
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "oIzwFPJUY+OwT2B6n7NPg8bMxEd4D0MKPe3GQxrXmEU=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    sha256 = "VlV6EkMKMGoUELUMgEp/OXdTJTifBqsoqrf/eZTyl1k=";

Looks like this is incorrect, according to the build logs. (Any clue what happened on your end to cause this, out of curiosity? I'm asking since you said it built fine.)
