From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Sun, 05 Dec 2021 05:42:55 +0000
Message-ID: <148593.rc762513874@nixpkgs.nixlore.dev>
In-Reply-To: <148593.patch.d6cc0ad96e0a@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.patch.d6cc0ad96e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r762513874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +, sgx-sdk
> +, shadow
> +, systemd
> +, util-linux
> +, which
> +, debug ? false
> +}:
> +with lib;

with lib should be used locally on meta or just be written out.
