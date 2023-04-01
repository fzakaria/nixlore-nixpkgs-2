From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.qtsystems: init at unstable-2019-01-03
Date: Sat, 01 Apr 2023 23:42:27 +0000
Message-ID: <214179.rc1155213544@nixpkgs.nixlore.dev>
In-Reply-To: <214179.patch.dd893bb29027@nixpkgs.nixlore.dev>
References: <214179@nixpkgs.nixlore.dev> <214179.patch.dd893bb29027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214179#discussion_r1155213544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtsystems.nix b/pkgs/development/libraries/qt-5/modules/qtsystems.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    wrapQtApp $bin/bin/servicefw
> +  '';
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ OPNA2608 ];

Shouldn't we also set at least license and description?
