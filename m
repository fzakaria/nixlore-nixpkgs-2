From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projecteur: init at 0.9.2
Date: Wed, 23 Mar 2022 16:02:30 +0000
Message-ID: <160366.rc833447716@nixpkgs.nixlore.dev>
In-Reply-To: <160366.patch.1cc9cfa9c77c@nixpkgs.nixlore.dev>
References: <160366@nixpkgs.nixlore.dev> <160366.patch.1cc9cfa9c77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160366#discussion_r833447716
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/projecteur/default.nix b/pkgs/os-specific/linux/projecteur/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, mkDerivation, fetchFromGitHub,
> +  cmake, pkg-config,
> +  qtbase, qtgraphicaleffects, wrapQtAppsHook }:
> +mkDerivation {
> +  pname = "projecteur";
> +  version = "v0.9.2";

typically we do not include a 'v' prefix in the version field.
