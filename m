From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Wed, 12 Oct 2022 20:05:42 +0000
Message-ID: <193551.rc993849989@nixpkgs.nixlore.dev>
In-Reply-To: <193551.rc993802746@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev> <193551.rc993802746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551#discussion_r993849989
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mac-fdisk/default.nix b/pkgs/tools/system/mac-fdisk/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    (fetchpatch {
> +      url = "https://git.adelielinux.org/adelie/packages/-/raw/1fa4c88ee21866eeb0feae8f6b0bf609a04711cc/user/mac-fdisk/mac-fdisk-non-glibc-support.patch";
> +      sha256 = "sha256-CBZUKf7dPvvpuG5L+SI1FQ4W7/fDgeKXHUMFkJNu/MY=";
> +    })
> +    (fetchpatch {
> +      url = "https://git.adelielinux.org/adelie/packages/-/raw/656ae6bf9f8a64aee95c4797b20bfe713627f1f4/user/mac-fdisk/flush-stdout.patch";
> +      sha256 = "sha256-k7+UPiUf/oCQdDhxDcC+FRwkxS89WSsYzFw6fUB/10I=";
> +    })

Maaaaany compilation and UX problems yes. I'll try to add some comments, though tracing all of them back to their hows and whys seems hard.
