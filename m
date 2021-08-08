From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss: init at 1.18.1, tests and module
Date: Sun, 08 Aug 2021 06:23:49 +0000
Message-ID: <133035.rc684722815@nixpkgs.nixlore.dev>
In-Reply-To: <133035.rc684664772@nixpkgs.nixlore.dev>
References: <133035@nixpkgs.nixlore.dev> <133035.rc684664772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133035#discussion_r684722815
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/freshrss/default.nix b/pkgs/servers/freshrss/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchFromGitHub, nixosTests }:
> +
> +let
> +  pname = "FreshRSS";
> +  version = "1.18.1";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

No, I won't make a recursive attribute set.
