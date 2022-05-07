From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: add wayland support
Date: Sat, 07 May 2022 22:20:57 +0000
Message-ID: <171991.rc867400679@nixpkgs.nixlore.dev>
In-Reply-To: <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
References: <171991@nixpkgs.nixlore.dev> <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171991#discussion_r867400679
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
> @@ -16,6 +30,10 @@ stdenv.mkDerivation rec {
>      wrapQtAppsHook
>    ];
>  
> +  buildInputs = [

No need to have a empty [ ]
