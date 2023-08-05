From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Sat, 05 Aug 2023 15:44:36 +0000
Message-ID: <245527.rc1285077509@nixpkgs.nixlore.dev>
In-Reply-To: <245527.r1563942213@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev> <245527.r1563942213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1285077509
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capstone/capstone4.nix b/pkgs/development/libraries/capstone/capstone4.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "capstone";
> +  version = "4.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "aquynh";

you should probably change owner here to capstone-engine since it's a redirect now
