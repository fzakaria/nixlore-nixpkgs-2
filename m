From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 02 Nov 2021 19:18:59 +0000
Message-ID: <141883.rc741395480@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc735003485@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc735003485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r741395480
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,451 @@
> [...]
> +    set -o xtrace # debug
> +
> +    # debug
> +    echo "postInstall: pwd = $(pwd)"
> +    echo "postInstall: find mkspecs"
> +    find mkspecs
> +    echo "postInstall: find build/mkspecs"
> +    find build/mkspecs

> currently, im splitting buildPhase and installPhase into 2 derivations

done in 3e50ae7

this brings the "debug installPhase feedback loop" from 2 hours down to 2 minutes : )
