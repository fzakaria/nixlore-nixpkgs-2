From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphwar: init at 1.0.0
Date: Tue, 21 Jun 2022 12:01:37 +0000
Message-ID: <178338.rc902531699@nixpkgs.nixlore.dev>
In-Reply-To: <178338.rc902085786@nixpkgs.nixlore.dev>
References: <178338@nixpkgs.nixlore.dev> <178338.rc902085786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178338#discussion_r902531699
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/graphwar/default.nix b/pkgs/games/graphwar/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "http://www.graphwar.com/";
> +    description = "An artillery game in which you must hit your enemies using mathematical functions.";
> +    license = licenses.gpl3;
> +    platforms = [ "x86_64-linux" ];

Java is only packaged for linux: https://github.com/NixOS/nixpkgs/blob/d17a56d90ecbd1b8fc908d49598fb854ef188461/pkgs/development/compilers/openjdk/meta.nix#L6
I updated it to use that.
