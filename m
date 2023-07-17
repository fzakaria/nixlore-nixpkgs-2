From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Mon, 17 Jul 2023 17:56:33 +0000
Message-ID: <243071.rc1265719666@nixpkgs.nixlore.dev>
In-Reply-To: <243071.patch.432849543039@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.patch.432849543039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1265719666
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -13,10 +13,13 @@
> [...]
>  , libgphoto2
>  , libraw
> +, libraw1394
>  , libftdi1
>  , libdc1394
>  , gpsd
>  , ffmpeg
> +, udev

```suggestion
, libftdi1
, libdc1394
, gpsd
, ffmpeg
```

(see the other comments)
