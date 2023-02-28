From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 01:34:27 +0000
Message-ID: <218265.rc1119486324@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119486324
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -1,6 +1,8 @@
> -final: prev: let
> +final: prev:
> +let
>    inherit (prev) lib pkgs;
> -in (lib.filterAttrs (attr: _: (prev ? "${attr}")) {
> +in
> +(lib.filterAttrs (attr: _: (prev ? "${attr}")) {

this is purely formatting?
