From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Thu, 26 Nov 2020 02:19:28 +0000
Message-ID: <104770.rc530736129@nixpkgs.nixlore.dev>
In-Reply-To: <104770.rc530367283@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.rc530367283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r530736129
X-GitHub-Login: cdepillabout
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

@Kiwi could you update the code here to link to the issue so that the nixpkg Haskell maintainers can track it?
