From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at unstable-2022-08-04
Date: Wed, 24 Aug 2022 18:40:51 +0000
Message-ID: <187900.rc954165392@nixpkgs.nixlore.dev>
In-Reply-To: <187900.rc954116011@nixpkgs.nixlore.dev>
References: <187900@nixpkgs.nixlore.dev> <187900.rc954116011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187900#discussion_r954165392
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

The tool supports different pickers and packends, so bemenu and pass are only one option out of a couple others. Is there a better way? or should I only just package the default ones and not provide a way to `override` them with other alternatives?
