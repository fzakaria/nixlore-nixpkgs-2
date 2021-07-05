From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC does not build with musl (ZuriHac 2021 edition)
Date: Mon, 05 Jul 2021 01:35:54 +0000
Message-ID: <129247.c873719688@nixpkgs.nixlore.dev>
In-Reply-To: <129247@nixpkgs.nixlore.dev>
References: <129247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129247#issuecomment-873719688
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR at #129289.

> Feel free to add that to `pkgs/top-level/release-haskell.nix` as soon as its working again. We already have some CI for `pkgsStatic.haskellPackages` in there (with a dedicated aggregate job set).

@sternenseemann I tried this but I haven't figured out how to exclude Darwin in there, will need some review suggestions how to do it right :)
