From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 17:41:52 +0000
Message-ID: <123287.rc642107012@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc641155589@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc641155589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642107012
X-GitHub-Login: a12l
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

See my comment.
