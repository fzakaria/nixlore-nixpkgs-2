From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Octave packages: auto update script and fixes
Date: Wed, 04 Jan 2023 01:59:11 +0000
Message-ID: <207359.rc1061083291@nixpkgs.nixlore.dev>
In-Reply-To: <207359.rc1059642526@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev> <207359.rc1059642526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359#discussion_r1061083291
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/octproj/default.nix b/pkgs/development/octave-modules/octproj/default.nix
> @@ -30,6 +30,5 @@ buildOctavePackage rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ KarlJoad ];
>      description = "GNU Octave bindings to PROJ library for cartographic projections and CRS transformations";
> -    broken = true; # error: unlink: operation failed: No such file or directory

Done
