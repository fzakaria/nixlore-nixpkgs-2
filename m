From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 4.19 -> 5.10
Date: Fri, 25 Dec 2020 21:53:38 +0000
Message-ID: <107597.rc548915079@nixpkgs.nixlore.dev>
In-Reply-To: <107597.rc548914870@nixpkgs.nixlore.dev>
References: <107597@nixpkgs.nixlore.dev> <107597.rc548914870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107597#discussion_r548915079
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libinih/default.nix b/pkgs/development/libraries/libinih/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ninja
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "";
> +    description = "A simple .INI file parser written in C";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;

Because I can't test anything else and I therefore cannot support them as a maintainer.
