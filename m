From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scaphandre: init at 0.5.0
Date: Sun, 25 Jun 2023 16:33:40 +0000
Message-ID: <238462.rc1241234669@nixpkgs.nixlore.dev>
In-Reply-To: <238462.patch.9656c71cf789@nixpkgs.nixlore.dev>
References: <238462@nixpkgs.nixlore.dev> <238462.patch.9656c71cf789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238462#discussion_r1241234669
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scaphandre/default.nix b/pkgs/servers/scaphandre/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, openssl
> +, powercap
> +, runCommand
> +, dieHook
> +}:
> +
> +let
> +  scaphandre = rustPlatform.buildRustPackage rec {

why bothering with a let binding here?
