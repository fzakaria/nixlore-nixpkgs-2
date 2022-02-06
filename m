From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artim-dark: init at unstable-2021-12-29
Date: Sun, 06 Feb 2022 23:53:12 +0000
Message-ID: <157436.rc800251423@nixpkgs.nixlore.dev>
In-Reply-To: <157436@nixpkgs.nixlore.dev>
References: <157436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157436#discussion_r800251423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/artim/default.nix b/pkgs/data/themes/artim/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenvNoCC, fetchgit }:
> +
> +stdenvNoCC.mkDerivation rec{
> +  pname = "artim-dark";
> +  version = "unstable-2021-12-29";
> +  # fetchFromGitHub would fail with no source archive not in gzip(???)

Can you paste the error?
