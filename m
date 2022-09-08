From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_elmerfem:_9.0_=E2=86=92_unstable-2022-08-30?=
Date: Thu, 08 Sep 2022 19:57:40 +0000
Message-ID: <189014.rc966368811@nixpkgs.nixlore.dev>
In-Reply-To: <189014.rc962337560@nixpkgs.nixlore.dev>
References: <189014@nixpkgs.nixlore.dev> <189014.rc962337560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189014#discussion_r966368811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -1,68 +1,78 @@
> [...]
> +    "-DWITH_ELMERGUI:BOOLEAN=TRUE"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_OpenGL_GL_PREFERENCE=GLVND"
> +  ];
> +
> +  preConfigure = ''
> +    patchShebangs ./

You are sure? Can we at least specific a directory?
