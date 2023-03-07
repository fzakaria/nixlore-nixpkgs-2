From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Tue, 07 Mar 2023 02:10:55 +0000
Message-ID: <219166.rc1127267472@nixpkgs.nixlore.dev>
In-Reply-To: <219166.patch.3966519d12be@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev> <219166.patch.3966519d12be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#discussion_r1127267472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -557,20 +564,56 @@ in
> [...]
> +      phonon
> +      qtbase
> +      qtdeclarative
> +      qtsvg
> +      qttools
> +      qtwayland
> +      sonnet
> +    ];

Why are passing through packages exactly which are not even used?
