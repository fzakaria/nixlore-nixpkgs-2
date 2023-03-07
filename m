From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Tue, 07 Mar 2023 05:34:57 +0000
Message-ID: <219166.rc1127362735@nixpkgs.nixlore.dev>
In-Reply-To: <219166.rc1127267472@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev> <219166.rc1127267472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#discussion_r1127362735
X-GitHub-Login: 7c6f434c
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

What do you mean not used? These are the packages used for generating the paths in the wrappers.
