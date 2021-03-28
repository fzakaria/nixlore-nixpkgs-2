From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Sun, 28 Mar 2021 19:20:25 +0000
Message-ID: <117545.rc602920362@nixpkgs.nixlore.dev>
In-Reply-To: <117545.rc602824428@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.rc602824428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r602920362
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tex-match/default.nix b/pkgs/tools/typesetting/tex/tex-match/default.nix
> @@ -0,0 +1,31 @@
> +{ rustPlatform, fetchFromGitHub, gtk3, pkg-config, glib, lib }:
> +
> +let
> +  version = "1.2.0";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "tex-match";
> +  inherit version;

> Missing a `rec` there. `let`'d `version` is fine IMO.

It's a matter of personal taste, but indeed `rec` is missing.
