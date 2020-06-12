From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitit: init at 0.13.0.0
Date: Fri, 12 Jun 2020 09:38:09 +0000
Message-ID: <89795.rc439315576@nixpkgs.nixlore.dev>
In-Reply-To: <89795.rc436635142@nixpkgs.nixlore.dev>
References: <89795@nixpkgs.nixlore.dev> <89795.rc436635142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89795#discussion_r439315576
X-GitHub-Login: Profpatsch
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

I am still none the wiser. Is there a step-by-step description of what I have to change where and commit to which branch in what order? 

I will merge this one here for now, but am open to doing it the “correct” way if somebody points me to clear documentation that is not spread over multiple Youtube videos and blogposts.
