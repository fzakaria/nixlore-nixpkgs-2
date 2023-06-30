From: "Amanse" <Amanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-rs: init at 0.1.3
Date: Fri, 30 Jun 2023 14:35:46 +0000
Message-ID: <218590.rc1247942075@nixpkgs.nixlore.dev>
In-Reply-To: <218590.rc1245859884@nixpkgs.nixlore.dev>
References: <218590@nixpkgs.nixlore.dev> <218590.rc1245859884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218590#discussion_r1247942075
X-GitHub-Login: Amanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/game-rs/default.nix b/pkgs/misc/game-rs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-M9/hFItoCL8fSrc0dFNn43unqkIaD179OGUdbXL6/Rs=";
> +  };
> +
> +  buildFeatures = [ "nixos" ];
> +
> +  propagatedBuildInputs = [ steam-run ];
> +
> +  cargoLock = {

ofcourse, I'll get right to it
