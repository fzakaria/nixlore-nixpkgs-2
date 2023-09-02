From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak mailctl
Date: Sat, 02 Sep 2023 22:27:28 +0000
Message-ID: <252899.rc1314013932@nixpkgs.nixlore.dev>
In-Reply-To: <252899.rc1313823548@nixpkgs.nixlore.dev>
References: <252899@nixpkgs.nixlore.dev> <252899.rc1313823548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252899#discussion_r1314013932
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

Normally, in this case, we open an issue (or PR depending on time and motivation) upstream, where we friendly point out, that there is a newer release of the dependency.
