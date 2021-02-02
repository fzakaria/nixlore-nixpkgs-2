From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: 0.8.0 -> 0.9.0
Date: Tue, 02 Feb 2021 18:07:55 +0000
Message-ID: <111603.rc568820101@nixpkgs.nixlore.dev>
In-Reply-To: <111603.rc568801883@nixpkgs.nixlore.dev>
References: <111603@nixpkgs.nixlore.dev> <111603.rc568801883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111603#discussion_r568820101
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -27,6 +27,8 @@ self: super: {
>    hls-retrie-plugin = self.callPackage ../tools/haskell/haskell-language-server/hls-retrie-plugin.nix { };
>    hls-class-plugin = self.callPackage ../tools/haskell/haskell-language-server/hls-class-plugin.nix { };
>    hls-eval-plugin = self.callPackage ../tools/haskell/haskell-language-server/hls-eval-plugin.nix { };
> +  ghcide = self.callPackage ../tools/haskell/haskell-language-server/ghcide.nix { };
> +  hls-plugin-api = self.callPackage ../tools/haskell/haskell-language-server/hls-plugin-api.nix { };

The ghcide-0.7.2.0 from https://github.com/haskell/haskell-language-server/tree/0.9.0/ghcide is substantially different from the one on hackage.
