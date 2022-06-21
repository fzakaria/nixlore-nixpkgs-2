From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphwar: init at 1.0.0
Date: Tue, 21 Jun 2022 01:28:19 +0000
Message-ID: <178338.rc902085786@nixpkgs.nixlore.dev>
In-Reply-To: <178338.patch.2c13f8ea9375@nixpkgs.nixlore.dev>
References: <178338@nixpkgs.nixlore.dev> <178338.patch.2c13f8ea9375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178338#discussion_r902085786
X-GitHub-Login: AndersonTorres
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

This is Java. Doesn't it run in all platforms?
