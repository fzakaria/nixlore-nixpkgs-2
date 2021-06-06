From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 06 Jun 2021 21:15:07 +0000
Message-ID: <123287.rc646188659@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643103620@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643103620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r646188659
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +, espeak-classic
> +
> +#
> +, withLibmagic ? true
> +, file
> +
> +#
> +, withTesseractAndLeptonica ? true

What is clear what the different dependencies enables in Arcan? Or shouldn't Nixpkgs contain any documentation about the different packages? If yes, why? Documentation is good.
