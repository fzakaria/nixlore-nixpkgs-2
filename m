From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: init at 3.2.0
Date: Mon, 03 Oct 2022 11:18:11 +0000
Message-ID: <193038.rc985669074@nixpkgs.nixlore.dev>
In-Reply-To: <193038.patch.af411622fd0e@nixpkgs.nixlore.dev>
References: <193038@nixpkgs.nixlore.dev> <193038.patch.af411622fd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193038#discussion_r985669074
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenv
> +, meson
> +, cmake
> +, pkg-config

Meson doesn't need cmake and pkg-config to generate support for those tools
```suggestion
```
