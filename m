From: "nanachi-gh" <nanachi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-dark-icons: fix icon theme name
Date: Fri, 25 Nov 2022 01:16:50 +0000
Message-ID: <202706.rc1031934187@nixpkgs.nixlore.dev>
In-Reply-To: <202706.rc1031933034@nixpkgs.nixlore.dev>
References: <202706@nixpkgs.nixlore.dev> <202706.rc1031933034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202706#discussion_r1031934187
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
> @@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
>      license = licenses.gpl3Only;
>      platforms = platforms.unix;
> -    maintainers = [ maintainers.nomisiv ];
> +    maintainers = with maintainers; [ nomisiv bigshaq9999 ];

> Are you a contributor already? O.o

I understood that 'maintainers' as whoever modified the files.  Remove them if I misunderstood it.
