From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 23 Oct 2021 19:05:43 +0000
Message-ID: <141883.rc735003485@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r735003485
X-GitHub-Login: cassandracomar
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

build seems to die here as this file doesn't exist, at least on the current HEAD.
