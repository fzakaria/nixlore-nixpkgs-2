From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Mon, 23 Nov 2020 23:35:32 +0000
Message-ID: <104717.rc529065463@nixpkgs.nixlore.dev>
In-Reply-To: <104717.patch.55f8d6f44bcb@nixpkgs.nixlore.dev>
References: <104717@nixpkgs.nixlore.dev> <104717.patch.55f8d6f44bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104717#discussion_r529065463
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +, fetchFromGitHub
> +, go-bindata
> +, lib
> +, llvmPackages
> +, mkYarnPackage
> +, pkg-config
> +, rustPlatform
> +, ... }:

Is the ellipsis necessary?
