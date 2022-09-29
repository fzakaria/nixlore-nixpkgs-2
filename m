From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Thu, 29 Sep 2022 14:53:51 +0000
Message-ID: <191618.rc983655175@nixpkgs.nixlore.dev>
In-Reply-To: <191618.patch.6eb58ad94f30@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev> <191618.patch.6eb58ad94f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#discussion_r983655175
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -48,4 +55,210 @@ self: super: {
> [...]
> +  jacinda = doDistribute super.jacinda;
> +  some = doJailbreak super.some;
> +
> +  fourmolu = super.fourmolu_0_8_2_0;
> +  # hls-fourmolu-plugin in this version has a to strict upper bound of fourmolu <= 0.5.0.0
> +  # hls-fourmolu-plugin = assert super.hls-fourmolu-plugin.version == "1.0.3.0"; doJailbreak super.hls-fourmolu-plugin;
> +
> +  # hls-ormolu-plugin = assert super.hls-ormolu-plugin.version == "1.0.2.1"; doJailbreak super.hls-ormolu-plugin;

If we don't need these, can we remove them?
