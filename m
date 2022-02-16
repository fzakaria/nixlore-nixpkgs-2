From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc9xx.aeson-diff: Fix build by jailbreaking
Date: Wed, 16 Feb 2022 18:01:55 +0000
Message-ID: <160196.rc808310126@nixpkgs.nixlore.dev>
In-Reply-To: <160196.rc807456367@nixpkgs.nixlore.dev>
References: <160196@nixpkgs.nixlore.dev> <160196.rc807456367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160196#discussion_r808310126
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> @@ -81,6 +81,7 @@ self: super: {
>    extra = dontCheck super.extra;
>  
>    # Jailbreaks & Version Updates
> +  aeson-diff = doJailbreak super.aeson-diff;

@cdepillabout I have changed the base branch to `haskell-updates` and added the comment to the files accordingly. Can you take one final look? Thanks!
