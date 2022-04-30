From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: 1.0.1 -> 1.0.2
Date: Sat, 30 Apr 2022 05:14:51 +0000
Message-ID: <170951.rc862303108@nixpkgs.nixlore.dev>
In-Reply-To: <170951.rc862257740@nixpkgs.nixlore.dev>
References: <170951@nixpkgs.nixlore.dev> <170951.rc862257740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170951#discussion_r862303108
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -19,12 +19,14 @@
> [...]
>  let
> -  version = "1.0.1";
> +  pname = "qFlipper";
> +  version = "1.0.2";
>    timestamp = "99999999999";
>    commit = "nix-${version}";
> -  hash = "sha256-vHBlrtQ06kjjXXGL/jSdpAPHgqb7Vn1c6jXZVXwxHPQ=";
> +  sha256 = "vHBlrtQ06kjjXXGL/jSdpAPHgqb7Vn1c6jXZVXwxHPQ=";

@SuperSandro2000 updaterScript could not process SRI with type — and I thought that if you specify hash type, you can waiver type from the hash itself  :\
