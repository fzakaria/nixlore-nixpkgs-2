From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iay: init at 0.4.0
Date: Mon, 12 Dec 2022 09:58:09 +0000
Message-ID: <204936.rc1045616710@nixpkgs.nixlore.dev>
In-Reply-To: <204936.patch.40c04f518a8f@nixpkgs.nixlore.dev>
References: <204936@nixpkgs.nixlore.dev> <204936.patch.40c04f518a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204936#discussion_r1045616710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, darwin
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "iay";
> +  version = "0.4.0";
> +
> +  src = fetchCrate {

There is a cargo lock in the repo https://github.com/aaqaishtyaq/iay/blob/trunk/Cargo.lock . Why not fetch that?
