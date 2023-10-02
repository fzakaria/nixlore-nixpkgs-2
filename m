From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootstrap-tools-cross: Rename bootstrap file jobs to be more descriptive
Date: Mon, 02 Oct 2023 07:20:50 +0000
Message-ID: <258540.rc1342349437@nixpkgs.nixlore.dev>
In-Reply-To: <258540.patch.1270ef59e9aa@nixpkgs.nixlore.dev>
References: <258540@nixpkgs.nixlore.dev> <258540.patch.1270ef59e9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258540#discussion_r1342349437
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
> @@ -15,18 +15,18 @@ in lib.mapAttrs (n: make) (with lib.systems.examples; {
> [...]
> -  armv7l     = armv7l-hf-multiplatform;
> -  aarch64    = aarch64-multiplatform;
> -  mipsel-linux-gnu         = mipsel-linux-gnu;
> +  armv5tel-linux   = sheevaplug;
> +  armv6l-linux     = raspberryPi;
> +  armv7l-linux     = armv7l-hf-multiplatform;
> +  aarch64-linux    = aarch64-multiplatform;
> +  mipsel-linux        = mipsel-linux-gnu;

Removed the `-gnu` because it does not seem significant
