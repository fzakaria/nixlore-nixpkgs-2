From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 03 Nov 2021 11:08:02 +0000
Message-ID: <141883.rc741832668@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc735035604@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc735035604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r741832668
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,534 @@
> [...]
> +      echo FIXME find bin 2 failed
> +    }
> +
> +    # fix: error: builder for 'qtbase-6.2.0.drv' failed to produce output path for output 'bin'
> +    # TODO how is this working in qt5?
> +    set -o xtrace
> +    mkdir $bin
> +    cp -r --verbose bin $bin

qtbase build is passing
