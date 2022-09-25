From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper, pkg-config, autoreconfHook, intltool to nativeBuildInputs
Date: Sun, 25 Sep 2022 07:26:01 +0000
Message-ID: <192851.rc979367610@nixpkgs.nixlore.dev>
In-Reply-To: <192851.patch.0734f54ef262@nixpkgs.nixlore.dev>
References: <192851@nixpkgs.nixlore.dev> <192851.patch.0734f54ef262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192851#discussion_r979367610
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onioncircuits/default.nix b/pkgs/tools/security/onioncircuits/default.nix
> @@ -10,8 +10,8 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "13mqif9b9iajpkrl9ijspdnvy82kxhprxd5mw3njk68rcn4z2pcm";
>    };
>  
> -  nativeBuildInputs = [ intltool ];
> -  buildInputs = [ intltool gtk3 gobject-introspection ];
> +  nativeBuildInputs = [ pkg-config intltool ];

```suggestion
  nativeBuildInputs = [ intltool ];
```

Pasted the wrong thing
