From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Fri, 28 Oct 2022 11:05:22 +0000
Message-ID: <194232.rc1007941567@nixpkgs.nixlore.dev>
In-Reply-To: <194232.rc1007671492@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.rc1007671492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1007941567
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/default.nix b/pkgs/applications/office/scribus/default.nix
> @@ -63,10 +64,15 @@ mkDerivation rec {
>        url = "https://github.com/scribusproject/scribus/commit/f2237b8f0b5cf7690e864a22ef7a63a6d769fa36.patch";
>        sha256 = "FXpLoX/a2Jy3GcfzrUUyVUfEAp5wAy2UfzfVA5lhwJw=";
>      })
> +    # For Poppler 22.05
> +    # Base off of https://github.com/scribusproject/scribus/commit/8acd29e97813b9132e3b51b2f05e8fac65819ed7.patch
> +    ./poppler-22.09.0.patch

Or better, pinned `https://github.com/archlinux/svntogit-community/raw/ea402a588c65d11973b148cf203b3463213431cf/trunk/scribus-1.5.8-poppler-22.09.0.patch`
