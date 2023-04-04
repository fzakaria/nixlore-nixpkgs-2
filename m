From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.distlib: remove unnecessary and unreproducible exe's
Date: Tue, 04 Apr 2023 15:44:44 +0000
Message-ID: <224670.rc1157448111@nixpkgs.nixlore.dev>
In-Reply-To: <224670.patch.68ee8c7d3930@nixpkgs.nixlore.dev>
References: <224670@nixpkgs.nixlore.dev> <224670.patch.68ee8c7d3930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224670#discussion_r1157448111
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distlib/default.nix b/pkgs/development/python-modules/distlib/default.nix
> @@ -18,6 +18,10 @@ buildPythonPackage rec {
>      setuptools
>    ];
>  
> +  postInstall = ''

Might be nice to make it conditional to non-windows platforms like in https://github.com/NixOS/nixpkgs/pull/223776/files
