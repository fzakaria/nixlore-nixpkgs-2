From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at unstable-2022-08-04
Date: Thu, 25 Aug 2022 01:09:50 +0000
Message-ID: <187900.rc954414638@nixpkgs.nixlore.dev>
In-Reply-To: <187900.rc954116011@nixpkgs.nixlore.dev>
References: <187900@nixpkgs.nixlore.dev> <187900.rc954116011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187900#discussion_r954414638
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tessen/default.nix b/pkgs/tools/security/tessen/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromSourcehut
> +, pass
> +, bemenu
> +, passBackend ? pass
> +, picker ? bemenu

Alright. How otherwise would I allow using any different pass backend and picker, though?
