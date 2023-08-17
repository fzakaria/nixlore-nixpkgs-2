From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] budgie.magpie: init at 0.9.2, replace Mutter with it on Budgie
Date: Thu, 17 Aug 2023 01:53:42 +0000
Message-ID: <249312.rc1296593116@nixpkgs.nixlore.dev>
In-Reply-To: <249312.patch.16e347c83d42@nixpkgs.nixlore.dev>
References: <249312@nixpkgs.nixlore.dev> <249312.patch.16e347c83d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249312#discussion_r1296593116
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/magpie/default.nix b/pkgs/desktops/budgie/magpie/default.nix
> @@ -0,0 +1,171 @@
> [...]
> +, sysprof
> +, libsysprof-capture
> +, desktop-file-utils
> +, libcap_ng
> +, egl-wayland
> +, graphene
> +, wayland
> +, wayland-protocols

Are wayland related dependencies still needed with https://github.com/BuddiesOfBudgie/magpie/commit/48e6e2696ecda373262c335e4272ac309b203d04?
