From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl88x2bu: 2023-02-24 -> 2023-03-17
Date: Mon, 08 May 2023 21:58:15 +0000
Message-ID: <229753.rc1187931284@nixpkgs.nixlore.dev>
In-Reply-To: <229753.rc1187912246@nixpkgs.nixlore.dev>
References: <229753@nixpkgs.nixlore.dev> <229753.rc1187912246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229753#discussion_r1187931284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/morrownr/88x2bu-20210702";
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.ralith ];
> +    maintainers = with maintainers; [ otavio ralith ];

using with for lists with duplicated prefixes is encouraged at least by me
