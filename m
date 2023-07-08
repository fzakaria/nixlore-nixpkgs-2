From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.datadog_trace: 0.82.0 -> 0.89.0
Date: Sat, 08 Jul 2023 03:53:13 +0000
Message-ID: <242166.rc1256898692@nixpkgs.nixlore.dev>
In-Reply-To: <242166.rc1256896509@nixpkgs.nixlore.dev>
References: <242166@nixpkgs.nixlore.dev> <242166.rc1256896509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242166#discussion_r1256898692
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -1,22 +1,51 @@
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = "-O2";
> +
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.rust.cargo
> +    rustPlatform.rust.rustc

Fixed.
