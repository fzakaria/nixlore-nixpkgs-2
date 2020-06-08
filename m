From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitit: init at 0.13.0.0
Date: Mon, 08 Jun 2020 11:46:01 +0000
Message-ID: <89795.rc436635142@nixpkgs.nixlore.dev>
In-Reply-To: <89795.patch.af9505aa6b5a@nixpkgs.nixlore.dev>
References: <89795@nixpkgs.nixlore.dev> <89795.patch.af9505aa6b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89795#discussion_r436635142
X-GitHub-Login: cdepillabout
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

If you submit this PR to the `haskell-updates` branch, then you shouldn't need this.

As soon as the daily update CI thing runs, `gitit` will be unmarked broken.
