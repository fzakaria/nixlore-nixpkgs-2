From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Sun, 22 May 2022 20:10:20 +0000
Message-ID: <173987.rc878919664@nixpkgs.nixlore.dev>
In-Reply-To: <173987.rc878915399@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev> <173987.rc878915399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#discussion_r878919664
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DNOGIT=1"
> +    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"

It's also set in the AUR: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=box64
But we usually don't build with debug symbols.
