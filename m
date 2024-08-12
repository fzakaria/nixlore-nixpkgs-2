From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 12 Aug 2024 18:15:19 +0000
Message-ID: <214906.rc1714197093@nixpkgs.nixlore.dev>
In-Reply-To: <214906.rc1714151018@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev> <214906.rc1714151018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#discussion_r1714197093
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/scanner.nix b/pkgs/development/libraries/wayland/scanner.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "dev"
> +  ];
> +  separateDebugInfo = true;
> +
> +  mesonFlags = [
> +    "-Ddocumentation=false"
> +    "-Dlibraries=false"
> +    "-Dtests=false"

Sure, applied here and in `default.nix, no rebuild.
