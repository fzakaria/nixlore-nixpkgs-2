From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coercer: fix build on darwin
Date: Sun, 14 May 2023 22:22:33 +0000
Message-ID: <231909.rc1193218329@nixpkgs.nixlore.dev>
In-Reply-To: <231909.patch.350603ae6761@nixpkgs.nixlore.dev>
References: <231909@nixpkgs.nixlore.dev> <231909.patch.350603ae6761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231909#discussion_r1193218329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/coercer/default.nix b/pkgs/tools/security/coercer/default.nix
> @@ -27,6 +27,10 @@ python3.pkgs.buildPythonApplication rec {
>      "coercer"
>    ];
>  
> +  postPatch = ''
> +    rm Coercer.py

This is not that standard so it should get a comment
