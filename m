From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcjs.vector: Fix evaluation failure
Date: Fri, 10 Dec 2021 11:34:57 +0000
Message-ID: <150002.rc766609313@nixpkgs.nixlore.dev>
In-Reply-To: <150002.rc766607638@nixpkgs.nixlore.dev>
References: <150002@nixpkgs.nixlore.dev> <150002.rc766607638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150002#discussion_r766609313
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
> @@ -101,9 +101,6 @@ self: super:
>    # still present here https://github.com/glguy/th-abstraction/issues/53
>    th-abstraction = dontCheck super.th-abstraction;
>  
> -  # https://github.com/haskell/vector/issues/410
> -  vector = appendPatch super.vector (../compilers/ghcjs/patches/vector-ghcjs-storable-set.patch);

> The patch file referenced by the offending line does not exist
