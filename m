From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_elmerfem:_9.0_=E2=86=92_unstable-2022-08-30?=
Date: Thu, 08 Sep 2022 20:01:51 +0000
Message-ID: <189014.rc966371847@nixpkgs.nixlore.dev>
In-Reply-To: <189014.rc962337560@nixpkgs.nixlore.dev>
References: <189014@nixpkgs.nixlore.dev> <189014.rc962337560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189014#discussion_r966371847
X-GitHub-Login: grindhold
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

naah. i dropped the whole thing and the build still works. it seems to be unneccessary.
