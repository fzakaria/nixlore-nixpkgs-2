From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Thu, 05 Oct 2023 13:22:27 +0000
Message-ID: <212119.rc1347413346@nixpkgs.nixlore.dev>
In-Reply-To: <212119@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1347413346
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    repo = "vmlinux";
> +    rev = "933f83becb45f5586ed5fd089e60d382aeefb409";
> +    hash = "sha256-CVEmKkzdFNLKCbcbeSIoM5QjYVLQglpz6gy7+ZFPgCY=";
> +  };
> +
> +in
> +rustPlatform.buildRustPackage rec {
> +

Unrequired space.
