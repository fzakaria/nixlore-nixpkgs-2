From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeflate: register static build as test (ref: #144207)
Date: Wed, 03 Nov 2021 13:08:08 +0000
Message-ID: <144438.rc741918141@nixpkgs.nixlore.dev>
In-Reply-To: <144438.patch.fd2eefbd8629@nixpkgs.nixlore.dev>
References: <144438@nixpkgs.nixlore.dev> <144438.patch.fd2eefbd8629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144438#discussion_r741918141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
> @@ -30,4 +30,5 @@ stdenv.mkDerivation rec {
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ orivej ];
>    };
> +  passthru.tests.static = pkgsStatic.libdeflate;

passthru should be before meta.
