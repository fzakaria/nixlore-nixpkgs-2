From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeflate: register static build as test (ref: #144207)
Date: Wed, 03 Nov 2021 13:21:11 +0000
Message-ID: <144438.rc741929281@nixpkgs.nixlore.dev>
In-Reply-To: <144438.rc741918141@nixpkgs.nixlore.dev>
References: <144438@nixpkgs.nixlore.dev> <144438.rc741918141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144438#discussion_r741929281
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
> @@ -30,4 +30,5 @@ stdenv.mkDerivation rec {
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ orivej ];
>    };
> +  passthru.tests.static = pkgsStatic.libdeflate;

Ok, I'll fix.
