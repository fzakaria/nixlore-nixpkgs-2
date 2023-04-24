From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 18:54:50 +0000
Message-ID: <227753.rc1175670424@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1175628432@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1175628432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1175670424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +, autoPatchelfHook
> +}:
> +
> +let
> +  version = "0.6.3";
> +  system = stdenv.hostPlatform.system;
> +  phpVersion = lib.versions.majorMinor php.version;
> +  variation = {

It would be also useful for regenerating the hashes to match `fetchurl` but it is up to you.
