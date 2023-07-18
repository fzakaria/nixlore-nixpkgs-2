From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 4d-minesweeper: init at 2.0
Date: Tue, 18 Jul 2023 07:36:32 +0000
Message-ID: <244054.rc1266357413@nixpkgs.nixlore.dev>
In-Reply-To: <244054.patch.d15df7a01f38@nixpkgs.nixlore.dev>
References: <244054@nixpkgs.nixlore.dev> <244054.patch.d15df7a01f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244054#discussion_r1266357413
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/4d-minesweeper/default.nix b/pkgs/games/4d-minesweeper/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    godot-headless
> +    unzip
> +  ];
> +
> +  buildInputs = [
> +    alsaLib

```suggestion
    alsa-lib
```
