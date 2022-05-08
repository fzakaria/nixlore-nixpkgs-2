From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 21.08.7.1 -> 21.08.8.2
Date: Sun, 08 May 2022 18:05:07 +0000
Message-ID: <172071.rc867524216@nixpkgs.nixlore.dev>
In-Reply-To: <172071.patch.5c52081c13ee@nixpkgs.nixlore.dev>
References: <172071@nixpkgs.nixlore.dev> <172071.patch.5c52081c13ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172071#discussion_r867524216
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -49,15 +52,17 @@ stdenv.mkDerivation rec {
> [...]
>    configureFlags = with lib;
>      [ "--with-freeipmi=${freeipmi}"
>        "--with-hwloc=${hwloc.dev}"
> +      "--with-json=${json_c.dev}"
> +      "--with-jwt=${libjwt}"
>        "--with-lz4=${lz4.dev}"
>        "--with-munge=${munge}"
> -      "--with-zlib=${zlib}"

Is it still built with zlib properly?
