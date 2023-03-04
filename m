From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reportlab: Move Pillow into propagatedBuildInputs
Date: Sat, 04 Mar 2023 09:16:26 +0000
Message-ID: <216761.rc1125425078@nixpkgs.nixlore.dev>
In-Reply-To: <216761.patch.d628793c1fac@nixpkgs.nixlore.dev>
References: <216761@nixpkgs.nixlore.dev> <216761.patch.d628793c1fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216761#discussion_r1125425078
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
> @@ -25,7 +25,9 @@ in buildPythonPackage rec {
>  
>    nativeCheckInputs = [ glibcLocales ];
>  
> -  buildInputs = [ ft pillow ];
> +  buildInputs = [ ft ];
> +

The EditorConfig check fails due to the trailing spaces:

```suggestion

```
