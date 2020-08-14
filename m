From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 14 Aug 2020 22:35:24 +0000
Message-ID: <95369.rc470892527@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r470892527
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2611,6 +2611,9 @@ extra-packages:
>    - yesod-persistent < 1.5              # pre-lts-11.x versions neeed by git-annex 6.20180227
>    - yesod-static ^>= 1.5                # pre-lts-11.x versions neeed by git-annex 6.20180227
>    - yesod-test ^>= 1.5                  # pre-lts-11.x versions neeed by git-annex 6.20180227
> +  - immortal == 0.2.2.1                 # required by Hasura

Can you annotate a hasura version here, so that we can have a ball park when to remove this? (also adding a date might make sense, but the other comments don‘t do either, so that's not a must.)
