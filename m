From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_zynaddsubfx:_3.0.5_=E2=86=92_3.0.6?=
Date: Fri, 05 Aug 2022 18:34:40 +0000
Message-ID: <185159.rc939097758@nixpkgs.nixlore.dev>
In-Reply-To: <185159.patch.1c395dbabe0b@nixpkgs.nixlore.dev>
References: <185159@nixpkgs.nixlore.dev> <185159.patch.1c395dbabe0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185159#discussion_r939097758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
> @@ -123,8 +139,9 @@ in stdenv.mkDerivation rec {
> [...]
>        else "https://zynaddsubfx.sourceforge.io";
>  
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ goibhniu kira-bruneau ];
> -    platforms = platforms.linux;
> +    platforms = platforms.all;
> +    broken = stdenv.isDarwin;

Please add a comment why it is broken.
