From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 12 Aug 2024 17:31:50 +0000
Message-ID: <214906.rc1714151018@nixpkgs.nixlore.dev>
In-Reply-To: <214906.patch.efaee7c99bfe@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev> <214906.patch.efaee7c99bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#discussion_r1714151018
X-GitHub-Login: SomeoneSerge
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

nit: `lib.mesonBool`
