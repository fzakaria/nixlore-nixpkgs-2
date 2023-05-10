From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kemai: init at 0.9.2
Date: Wed, 10 May 2023 10:35:05 +0000
Message-ID: <229676.rc1189711808@nixpkgs.nixlore.dev>
In-Reply-To: <229676.rc1185069491@nixpkgs.nixlore.dev>
References: <229676@nixpkgs.nixlore.dev> <229676.rc1185069491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229676#discussion_r1189711808
X-GitHub-Login: poelzi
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

it allows to disable conan dependency that is broken und unused
