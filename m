From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Mon, 17 Aug 2020 16:04:42 +0000
Message-ID: <95596.rc471582331@nixpkgs.nixlore.dev>
In-Reply-To: <95596.rc471560796@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.rc471560796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r471582331
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # recommended build flags for foot as per INSTALL.md
> +  # https://codeberg.org/dnkl/foot/src/branch/master/INSTALL.md#user-content-release-build
> +  preConfigure = ''
> +    export CFLAGS+="-O3 -fno-plt"
> +  '';
> +
> +  mesonFlags = [ "--buildtype=release" "-Db_lto=true" ];

And here.
