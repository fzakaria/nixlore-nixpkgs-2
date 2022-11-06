From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terminus_font: make possible to use variants
Date: Sun, 06 Nov 2022 20:08:20 +0000
Message-ID: <190593.rc1014885262@nixpkgs.nixlore.dev>
In-Reply-To: <190593.rc989211453@nixpkgs.nixlore.dev>
References: <190593@nixpkgs.nixlore.dev> <190593.rc989211453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190593#discussion_r1014885262
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/terminus-font/default.nix b/pkgs/data/fonts/terminus-font/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, python3
>  , bdftopcf, mkfontscale
> +, variants ? []

@SuperSandro2000 Is there a good example how to use `types.enum` at this level? Enums don't seem to be a documented feature of Nix language and I don't see that enums were used anywhere in pkgs/
