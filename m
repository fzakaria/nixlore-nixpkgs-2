From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: init at unstable-2023-09-28
Date: Thu, 28 Sep 2023 16:57:58 +0000
Message-ID: <257673.rc1340440866@nixpkgs.nixlore.dev>
In-Reply-To: <257673.patch.acc74f930f0c@nixpkgs.nixlore.dev>
References: <257673@nixpkgs.nixlore.dev> <257673.patch.acc74f930f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257673#discussion_r1340440866
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  pkgs,
> +  stdenv,

`pkgs` and `stdenv` don't seem to be used
