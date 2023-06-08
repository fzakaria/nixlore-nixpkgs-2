From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.uuagc-cabal: Mark as no longer broken
Date: Thu, 08 Jun 2023 09:50:31 +0000
Message-ID: <236591.rc1222738098@nixpkgs.nixlore.dev>
In-Reply-To: <236591.rc1222563452@nixpkgs.nixlore.dev>
References: <236591@nixpkgs.nixlore.dev> <236591.rc1222563452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236591#discussion_r1222738098
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -307562,7 +307562,6 @@ self: {
>         description = "Cabal plugin for UUAGC";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;

Ah, I had committed through the "Commit suggestion" button, but that sadly throws a consistent error. I've now committed and pushed it manually as 512c48d
