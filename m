From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screentest: init at unstable-2021-05-10
Date: Sun, 06 Aug 2023 20:23:07 +0000
Message-ID: <244757.rc1285258766@nixpkgs.nixlore.dev>
In-Reply-To: <244757.rc1277941510@nixpkgs.nixlore.dev>
References: <244757@nixpkgs.nixlore.dev> <244757.rc1277941510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244757#discussion_r1285258766
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/screentest/default.nix b/pkgs/applications/graphics/screentest/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, automake
> +, intltool
> +, libtool
> +, pkg-config
> +, gtk2
> +}:
> +
> +stdenv.mkDerivation rec {

Yeah sure, Drupol has some good links in his comment here: https://github.com/NixOS/nixpkgs/pull/242774#discussion_r1263382624
