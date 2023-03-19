From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Sun, 19 Mar 2023 18:22:50 +0000
Message-ID: <206407.rc1141440886@nixpkgs.nixlore.dev>
In-Reply-To: <206407.rc1139183873@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.rc1139183873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1141440886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -0,0 +1,52 @@
> +{ buildDotnetModule, mkNugetDeps, emptyFile, lib, dotnet-sdk }:
> +let

see the finalAttrs here https://github.com/NixOS/nixpkgs/blob/49966f2c7139521b1c84af4c76c72725e1eafd2e/doc/stdenv/meta.chapter.md#nixos-tests to avoid this
