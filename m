From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] haskellPackages.{github,nix-thunk}: Fix
Date: Thu, 16 Dec 2021 01:11:54 +0000
Message-ID: <150915.rc770153051@nixpkgs.nixlore.dev>
In-Reply-To: <150915.patch.8538411cf1e5@nixpkgs.nixlore.dev>
References: <150915@nixpkgs.nixlore.dev> <150915.patch.8538411cf1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150915#discussion_r770153051
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1677,12 +1677,16 @@ self: super: {
> [...]
> +    (pkgs.fetchpatch {
> +      url = "https://github.com/obsidiansystems/nix-thunk/commit/49d27a85dd39cd9413c99958c67e596756a502b5.patch";
> +      sha256 = "1p1n0123yrbdqyfk4kx3gq6bdv65l1bxgbsg51ckcwclg54xp2p5";
> +    })
> +    (pkgs.fetchpatch {
> +      url = "https://github.com/obsidiansystems/nix-thunk/commit/512867c651977265d5d8f456b538f7a364ec8a8b.patch";
> +      sha256 = "121yg26y4g28k8xv7y1j6c3pxm17vsjn3vi62kkc8g928c47yd02";
> +    })

Like I said in https://github.com/NixOS/nixpkgs/pull/150635, I'd like comments on these patches before this is merged.
