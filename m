From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 12 Aug 2024 17:40:40 +0000
Message-ID: <214906.rc1714160468@nixpkgs.nixlore.dev>
In-Reply-To: <214906.rc1714153309@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev> <214906.rc1714153309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#discussion_r1714160468
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/scanner.nix b/pkgs/development/libraries/wayland/scanner.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  mesonFlags = [
> +    "-Ddocumentation=false"
> +    "-Dlibraries=false"
> +    "-Dtests=false"
> +  ];
> +
> +  depsBuildBuild = [ pkg-config ];

(For this reason, if it's non-obvious and isn't already, it would make a lot more sense for this to be explained in doc/, rather than in every package that builds programs for the build system that use a library)
