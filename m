From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.matklad.rust-analyzer: fix #152285 on aarch64-darwin
Date: Tue, 04 Jan 2022 11:50:39 +0000
Message-ID: <152286.rc778022797@nixpkgs.nixlore.dev>
In-Reply-To: <152286.patch.f09e53f28142@nixpkgs.nixlore.dev>
References: <152286@nixpkgs.nixlore.dev> <152286.patch.f09e53f28142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152286#discussion_r778022797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
> @@ -8,6 +8,8 @@
>  , esbuild
>  , pkg-config
>  , libsecret
> +, stdenv
> +, darwin

darwin should like pkgs not be used as an input.
