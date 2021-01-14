From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago 1.6.1 -> 1.8.0
Date: Thu, 14 Jan 2021 14:14:20 +0000
Message-ID: <109339.rc557423784@nixpkgs.nixlore.dev>
In-Reply-To: <109339.rc557091007@nixpkgs.nixlore.dev>
References: <109339@nixpkgs.nixlore.dev> <109339.rc557091007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109339#discussion_r557423784
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -6,17 +6,20 @@
> [...]
> +, fetchgit
> +, writeShellScriptBin
>  , cudnn ? null
>  , cudatoolkit ? null
>  , mesa ? null
>  , opencl-headers ? null
>  , ocl-icd ? null
> +, openssl ? null

These too.
