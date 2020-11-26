From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Thu, 26 Nov 2020 01:31:57 +0000
Message-ID: <104770.rc530723475@nixpkgs.nixlore.dev>
In-Reply-To: <104770.rc530367283@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.rc530367283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r530723475
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -335,7 +338,7 @@ self: super: {
>      then dontCheck super.math-functions # "erf table" test fails on Darwin https://github.com/bos/math-functions/issues/63
>      else super.math-functions;
>    matplotlib = dontCheck super.matplotlib;
> -
> +  matterhorn = doJailbreak super.matterhorn; # this is needed until the end of time

lol yes, because I was being funny and didn't have an issue to put there yet. I have too many things going on and get distracted by shiny things. I was in the mood to update the PR with the changes for glirc before I was in the mood to file an issue; I hate making issues. "No Issues! only PRs!" I have made one now
