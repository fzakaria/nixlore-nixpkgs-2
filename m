From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: Add `localConfig` and `shellAliases` parameters.
Date: Thu, 22 Sep 2022 07:47:05 +0000
Message-ID: <191679.rc977312369@nixpkgs.nixlore.dev>
In-Reply-To: <191679.rc975404112@nixpkgs.nixlore.dev>
References: <191679@nixpkgs.nixlore.dev> <191679.rc975404112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191679#discussion_r977312369
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
> @@ -1,19 +1,43 @@
> -{ lib, writeShellScriptBin, fish }:
> +{ lib, writeShellScriptBin, fish, writeTextFile }:
>  
>  with lib;

Here you go, I removed it. I hope it's ok.
