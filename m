From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: init at 1.0.27
Date: Mon, 13 Mar 2023 15:37:47 +0000
Message-ID: <220724.rc1134183411@nixpkgs.nixlore.dev>
In-Reply-To: <220724.rc1133957989@nixpkgs.nixlore.dev>
References: <220724@nixpkgs.nixlore.dev> <220724.rc1133957989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220724#discussion_r1134183411
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wasm-tools/default.nix b/pkgs/tools/misc/wasm-tools/default.nix
> @@ -0,0 +1,39 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +, stdenv

Ouch. I am a maintainer of some packages and I just learnt about it, sorry. Updated, thanks!
