From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak mailctl
Date: Sat, 02 Sep 2023 12:41:39 +0000
Message-ID: <252899.rc1313823548@nixpkgs.nixlore.dev>
In-Reply-To: <252899.patch.fdc5f7e0cb69@nixpkgs.nixlore.dev>
References: <252899@nixpkgs.nixlore.dev> <252899.patch.fdc5f7e0cb69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252899#discussion_r1313823548
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -112,6 +112,7 @@ extra-packages:
>    - hspec-discover < 2.8                # 2022-04-07: Needed for tasty-hspec 1.1.6
>    - hspec-meta < 2.8                    # 2022-12-07: Needed for elmPackages.elm / hspec-discover
>    - hspec-golden == 0.1.*               # 2022-04-07: Needed for elm-format
> +  - http2 < 3.3                         # 2023-08-24: Needed for twain

Can you add a comment which twain version needs the override and a link to a pr or issue upstream.
