From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitit: init at 0.13.0.0
Date: Tue, 09 Jun 2020 07:44:08 +0000
Message-ID: <89795.rc437201688@nixpkgs.nixlore.dev>
In-Reply-To: <89795.rc436635142@nixpkgs.nixlore.dev>
References: <89795@nixpkgs.nixlore.dev> <89795.rc436635142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89795#discussion_r437201688
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1405,6 +1405,9 @@ self: super: {
>    # $HOME, which we don't have in our build sandbox.
>    cabal-install-parsers = dontCheck super.cabal-install-parsers;
>  
> +  # gitit is unbroken in the latest release
> +  gitit = markUnbroken super.gitit;

I fear I didn't mention the fact that hackage2nix generates the broken flags explicitly.
