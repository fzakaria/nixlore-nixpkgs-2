From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2048: refactor
Date: Sun, 16 Jan 2022 21:08:00 +0000
Message-ID: <155254.rc785494673@nixpkgs.nixlore.dev>
In-Reply-To: <155254.rc785491782@nixpkgs.nixlore.dev>
References: <155254@nixpkgs.nixlore.dev> <155254.rc785491782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155254#discussion_r785494673
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/n2048/default.nix b/pkgs/games/n2048/default.nix
> @@ -1,35 +1,26 @@
> [...]
> -let
> -  s =
> -  rec {
> -    baseName = "n2048";
> +
> +stdenv.mkDerivation rec {
> +    pname = "n2048";
>      version = "0.1";

sorry I forgot to run `nixpkgs-fmt`. should be fixed now
