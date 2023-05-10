From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kemai: init at 0.9.2
Date: Wed, 10 May 2023 13:29:57 +0000
Message-ID: <229676.rc1189915276@nixpkgs.nixlore.dev>
In-Reply-To: <229676.rc1185069491@nixpkgs.nixlore.dev>
References: <229676@nixpkgs.nixlore.dev> <229676.rc1185069491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229676#discussion_r1189915276
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kemai/default.nix b/pkgs/applications/misc/kemai/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    qt6.qttools
> +    qt6.qtlanguageserver
> +    xorg.libXScrnSaver
> +    magic-enum
> +    spdlog
> +  ];
> +  cmakeFlags = [ "-DUSE_CONAN=OFF" ];
> +  patches = [ ./cmake.patch ];

Give a more descriptive name to it, something like `000-cmake-disable-conan.diff`

Also, as a matter of convention, `.patch` file extension is for mail-like commented patches (those including a header with authorship and description on the body before the diff lines), whereas `.diff` is for raw diff files.
