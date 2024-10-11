From: "hsyl20" <hsyl20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Fri, 11 Oct 2024 15:10:08 +0000
Message-ID: <212716.c2407616831@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-2407616831
X-GitHub-Login: hsyl20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why `haskus-utils-variant-3.5` is marked broken.

Anyway the next release of `ghcup` should be much easier to distribute because it switches from `haskus-utils-variant` to `variant` (cf https://github.com/haskell/ghcup-hs/commit/31274cbeecfe373e8e54167975bb0e65f5b72587)

@hasufell is there a release planned soon?
