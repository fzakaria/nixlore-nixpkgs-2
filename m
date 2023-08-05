From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Sat, 05 Aug 2023 13:12:02 +0000
Message-ID: <240139.rc1285052813@nixpkgs.nixlore.dev>
In-Reply-To: <240139.rc1285027673@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev> <240139.rc1285027673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#discussion_r1285052813
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      libXcursor
> +      libXrandr
> +      libXi
> +      stdenv.cc.cc.lib
> +    ];
> +
> +  preFixup = ''
> +    echo "libPath=${libPath}"

Yes, removed.
