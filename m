From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 4.19 -> 5.10
Date: Fri, 25 Dec 2020 21:49:16 +0000
Message-ID: <107597.rc548914870@nixpkgs.nixlore.dev>
In-Reply-To: <107597.r558837828@nixpkgs.nixlore.dev>
References: <107597@nixpkgs.nixlore.dev> <107597.r558837828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107597#discussion_r548914870
X-GitHub-Login: TredwellGit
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

Why `platforms.linux` instead of `platforms.all`?
