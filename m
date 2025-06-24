From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gow: init at 0-unstable-2025-03-28
Date: Tue, 24 Jun 2025 13:10:18 +0000
Message-ID: <238561.rc2163965818@nixpkgs.nixlore.dev>
In-Reply-To: <238561.patch.47263cda4343@nixpkgs.nixlore.dev>
References: <238561@nixpkgs.nixlore.dev> <238561.patch.47263cda4343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238561#discussion_r2163965818
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  versionCheckHook,

Can you remove this unused import?
