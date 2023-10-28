From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 23.7.1.1215-1 -> 23.9.1.962-1
Date: Sat, 28 Oct 2023 16:25:34 +0000
Message-ID: <249159.rc1375278963@nixpkgs.nixlore.dev>
In-Reply-To: <249159@nixpkgs.nixlore.dev>
References: <249159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249159#discussion_r1375278963
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-ffmpeg-codecs/default.nix b/pkgs/applications/networking/browsers/yandex-ffmpeg-codecs/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "111306";
> +
> +  src = fetchurl {
> +    url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_34.snap";
> +    sha256 = "sha256-Dna9yFgP7JeQLAeZWvSZ+eSMX2yQbX2/+mX0QC22lYY=";
> +  };
> +
> +  buildInputs = [ squashfsTools ];

```suggestion
  nativeBuildInputs = [ squashfsTools ];
```
