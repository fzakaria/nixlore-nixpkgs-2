From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chayang: init at 0.1.0
Date: Sun, 06 Aug 2023 19:29:47 +0000
Message-ID: <226625.rc1285254459@nixpkgs.nixlore.dev>
In-Reply-To: <226625.patch.47851fa30f24@nixpkgs.nixlore.dev>
References: <226625@nixpkgs.nixlore.dev> <226625.patch.47851fa30f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226625#discussion_r1285254459
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/chayang/default.nix b/pkgs/tools/wayland/chayang/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    wayland-protocols
> +    wayland
> +  ];
> +
> +  meta = with lib; {

Please keep `meta` attributes sorted alphabetically.
