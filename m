From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2
Date: Mon, 13 Feb 2023 11:35:28 +0000
Message-ID: <216145.rc1104349886@nixpkgs.nixlore.dev>
In-Reply-To: <216145.rc1104329840@nixpkgs.nixlore.dev>
References: <216145@nixpkgs.nixlore.dev> <216145.rc1104329840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216145#discussion_r1104349886
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "ida-free";
> +  version = "8.2.230124";
> +
> +  src = fetchurl {
> +    url = "https://web.archive.org/web/20230213091148if_/https://out7.hex-rays.com/files/idafree82_linux.run";
> +    sha256 = "sha256-pcyb8M39FJVsWUAQiXy17nOtVUhPkPsE24YqhK9rK58=";
> +  };

i wrote it, its public domain. yepp, could be shorter ...

i updated versionDate so now the version is 8.2.230124
