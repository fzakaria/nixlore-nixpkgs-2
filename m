From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.poppler-qt5: 0.24.2 -> 21.1.0
Date: Mon, 26 Apr 2021 22:58:22 +0000
Message-ID: <120798.rc620706342@nixpkgs.nixlore.dev>
In-Reply-To: <120798.rc620704280@nixpkgs.nixlore.dev>
References: <120798@nixpkgs.nixlore.dev> <120798.rc620704280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120798#discussion_r620706342
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poppler-qt5/default.nix b/pkgs/development/python-modules/poppler-qt5/default.nix
> @@ -1,35 +1,78 @@
> [...]
> +, fetchpatch
>  , substituteAll
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "python-poppler-qt5";
> -  version = "0.24.2";
> +  pname = "poppler-qt5";

Reverted... I had removed it because it looked weird with the double python prefix.
