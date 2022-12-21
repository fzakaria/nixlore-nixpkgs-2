From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Wed, 21 Dec 2022 14:13:04 +0000
Message-ID: <206707.rc1054434759@nixpkgs.nixlore.dev>
In-Reply-To: <206707.patch.cb93ebaeec23@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev> <206707.patch.cb93ebaeec23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#discussion_r1054434759
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/retroarch-assets.nix b/pkgs/applications/emulators/retroarch/retroarch-assets.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-j1npVKEknq7hpFr/XfST2GNHI5KnEYjZAM0dw4tMsYk=";
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    # By default install in $(PREFIX)/share/libretro/assets
> +    # that is not in RetroArch's assets path
> +    "INSTALLDIR=$(PREFIX)/share/retroarch/assets"

I don't understand this comment. Is the path mentioned there wrong? Should it match the INSTALLDIR=?
