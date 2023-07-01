From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone-kingdoms: init at 0.5.0
Date: Sat, 01 Jul 2023 23:36:55 +0000
Message-ID: <240975.rc1249006367@nixpkgs.nixlore.dev>
In-Reply-To: <240975.patch.20755b90dc1e@nixpkgs.nixlore.dev>
References: <240975@nixpkgs.nixlore.dev> <240975.patch.20755b90dc1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240975#discussion_r1249006367
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stone-kingdoms/default.nix b/pkgs/games/stone-kingdoms/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "stone-kingdoms";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitLab {
> +    owner = pname;

Do not parameterize `pname`.
