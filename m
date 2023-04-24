From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: 0.7.1 -> 0.8.2
Date: Mon, 24 Apr 2023 06:49:19 +0000
Message-ID: <220365.rc1174852654@nixpkgs.nixlore.dev>
In-Reply-To: <220365.patch.ad86cb327212@nixpkgs.nixlore.dev>
References: <220365@nixpkgs.nixlore.dev> <220365.patch.ad86cb327212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220365#discussion_r1174852654
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/pasystray/default.nix b/pkgs/tools/audio/pasystray/default.nix
> @@ -5,25 +5,27 @@
> [...]
>      (fetchpatch {
> -      url = "https://sources.debian.org/data/main/p/pasystray/0.7.1-1/debian/patches/0001-Build-against-ayatana-appindicator.patch";
> -      sha256 = "0hijphrf52n2zfwdnrmxlp3a7iwznnkb79awvpzplz0ia2lqywpw";
> +      url = "https://sources.debian.org/data/main/p/pasystray/0.8.1-1/debian/patches/0001-Build-against-ayatana-appindicator.patch";
> +      sha256 = "sha256-/HKPqVARfHr/3Vyls6a1n8ejxqW9Ztu4+8KK4jK8MkI=";
>      })
> -  ];
> +    # https://github.com/christophgysin/pasystray/issues/90#issuecomment-361881076

In addition to the links, please add a short description of the patch, just use the commit message if feeling lazy.
