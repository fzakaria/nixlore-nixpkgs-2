From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: Add `variantSuffix`, fix `musl`+`integer-simple`
Date: Thu, 23 Sep 2021 18:07:01 +0000
Message-ID: <138524.rc715036329@nixpkgs.nixlore.dev>
In-Reply-To: <138524.rc712313481@nixpkgs.nixlore.dev>
References: <138524@nixpkgs.nixlore.dev> <138524.rc712313481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138524#discussion_r715036329
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -91,7 +91,7 @@ in {
>          # aarch64 ghc865Binary gets SEGVs due to haskell#15449 or similar

Yes, that makes sense.
