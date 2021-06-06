From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.reactive-banana: specify dependency versions
Date: Sun, 06 Jun 2021 11:03:34 +0000
Message-ID: <125893.rc646115469@nixpkgs.nixlore.dev>
In-Reply-To: <125893.patch.4008a690340b@nixpkgs.nixlore.dev>
References: <125893@nixpkgs.nixlore.dev> <125893.patch.4008a690340b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125893#discussion_r646115469
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1949,5 +1949,7 @@ EOT
>      testTarget = "libarchive-test --test-options='-j1'";
>    };
>  
> -  reactive-banana = super.reactive-banana.override { hashable = self.hashable_1_2_7_0; semigroups = self.semigroups_0_18_5;};
> +  # unrestrict bounds for hashable and semigroups
> +  # https://github.com/NixOS/nixpkgs/pull/125893

Can you instead open an issue in <https://github.com/HeinrichApfelmus/reactive-banana> saying that their bounds are to strict and that they should update them on hackage? And link it here of course.
