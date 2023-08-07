From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Mon, 07 Aug 2023 17:35:02 +0000
Message-ID: <245527.rc1286196137@nixpkgs.nixlore.dev>
In-Reply-To: <245527.rc1285077529@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev> <245527.rc1285077529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1286196137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
> @@ -7,15 +7,22 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "capstone";
> -  version = "4.0.2";
> +  version = "5.0-post1";

yes, because otherwise the update bot will create a PR with an update immediately
