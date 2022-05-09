From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmerfem: make elmerfem-9.0 run properly
Date: Mon, 09 May 2022 09:47:24 +0000
Message-ID: <170792.rc867833196@nixpkgs.nixlore.dev>
In-Reply-To: <170792.rc867558555@nixpkgs.nixlore.dev>
References: <170792@nixpkgs.nixlore.dev> <170792.rc867558555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170792#discussion_r867833196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -13,19 +13,45 @@ stdenv.mkDerivation rec {
> [...]
> +    libGL
> +    libGLU
> +    opencascade
> +    vtkWithQt5
> +  ];
>  
>    preConfigure = ''
>      patchShebangs ./

> I don’t think this is an issue.

Well, it takes longer if the script looks at every file.
