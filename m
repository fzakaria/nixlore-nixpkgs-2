From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sat, 14 Jan 2023 21:12:06 +0000
Message-ID: <186810.rc1070421230@nixpkgs.nixlore.dev>
In-Reply-To: <186810.rc1070317540@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.rc1070317540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1070421230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, callPackage
> +, pkg-config
> +, openssl
> +, python3
> +, deno
> +, librusty_v8 ? callPackage ../../development/web/deno/librusty_v8.nix { }

This should be added to top-level or passthru.
Relying on the fallback is bad coding style.
