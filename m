From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.uuagc-cabal: Mark as no longer broken
Date: Thu, 08 Jun 2023 07:19:14 +0000
Message-ID: <236591.rc1222563452@nixpkgs.nixlore.dev>
In-Reply-To: <236591.patch.512c48da84e3@nixpkgs.nixlore.dev>
References: <236591@nixpkgs.nixlore.dev> <236591.patch.512c48da84e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236591#discussion_r1222563452
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -307562,7 +307562,6 @@ self: {
>         description = "Cabal plugin for UUAGC";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;

If you leave `hydraPlatforms = lib.platforms.none`, then this package doesn't actually get built on Hydra.

```suggestion
```

_edit_: Hmm, I can't seem to commit this myself...

@FPtje could you add this to your PR?
