From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosstool-ng: init at 1.25.0
Date: Tue, 01 Nov 2022 00:52:13 +0000
Message-ID: <198738.rc1009984229@nixpkgs.nixlore.dev>
In-Reply-To: <198738.rc1009875576@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev> <198738.rc1009875576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738#discussion_r1009984229
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crosstool-ng/toolchains.nix b/pkgs/development/compilers/crosstool-ng/toolchains.nix
> @@ -0,0 +1,39 @@
> [...]
> +, writeShellScript
> +}:
> +
> +let toolchains = import ./configs.nix;
> +in
> +(builtins.mapAttrs
> +  (name: { configFromSample, sourceSha256 }: stdenv.mkDerivation {
> +    name = "crosstool-ng-toolchain-${name}";

Done!
