From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: init at 1.0.27
Date: Mon, 13 Mar 2023 14:15:16 +0000
Message-ID: <220724.rc1134019827@nixpkgs.nixlore.dev>
In-Reply-To: <220724.rc1133957989@nixpkgs.nixlore.dev>
References: <220724@nixpkgs.nixlore.dev> <220724.rc1133957989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220724#discussion_r1134019827
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wasm-tools/default.nix b/pkgs/tools/misc/wasm-tools/default.nix
> @@ -0,0 +1,39 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +, stdenv

> [Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)
