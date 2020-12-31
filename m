From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Thu, 31 Dec 2020 19:26:47 +0000
Message-ID: <107214.rc550671180@nixpkgs.nixlore.dev>
In-Reply-To: <107214.rc546452697@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.rc546452697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r550671180
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -293,30 +328,32 @@ rec {
> [...]
> -      ARM_BIG_LITTLE_CPUIDLE n
> -
> -      # Disable OABI to have seccomp_filter (required for systemd)
> -      # https://github.com/raspberrypi/firmware/issues/651
> -      OABI_COMPAT n
> -    '';
> +    linux-kernel = {
> +      name = "armv7l-hf-multiplatform";

I am not quite sure what it is for, or whether it should exist, so I put with the Linux stuff for now.
