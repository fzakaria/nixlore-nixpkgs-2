From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Tue, 24 Nov 2020 00:17:23 +0000
Message-ID: <104717.rc529079973@nixpkgs.nixlore.dev>
In-Reply-To: <104717.rc529065463@nixpkgs.nixlore.dev>
References: <104717@nixpkgs.nixlore.dev> <104717.rc529065463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104717#discussion_r529079973
X-GitHub-Login: danderson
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

Huh, I guess not! Force of habit from my NixOS configs. Removed.
