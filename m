From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Fri, 28 May 2021 02:26:13 +0000
Message-ID: <123287.rc641155589@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r641155589
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +  # 
> +, withLibmagic ? true
> +, file
> +
> +  #
> +, withTesseractAndLeptonica ? true
> +, tesseract
> +, leptonica

Why that so weird option? The usual would be `withTesseract` and a `withLeptonica` as separate entities.

If there is a reason to it, as "Arcan has a RunSuperDuper optional; it needs leptonica and tesseract to work", the usual way is to use a meaningful name as `withRunSuperDuper`.
