From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Tue, 23 Aug 2022 18:27:13 +0000
Message-ID: <161278.rc952979401@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc952972084@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc952972084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r952979401
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,75 @@
> +{ pkgs, lib, stdenv }:
> +/*
> +  Create a systemd portable service image
> +  https://systemd.io/PORTABLE_SERVICES/
> +
> +  Example:
> +  …

yes, I'll add a example once all is done
