From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterhorn: fix build
Date: Tue, 14 Jul 2020 21:59:06 +0000
Message-ID: <92618.rc454670132@nixpkgs.nixlore.dev>
In-Reply-To: <92618.rc451237255@nixpkgs.nixlore.dev>
References: <92618@nixpkgs.nixlore.dev> <92618.rc451237255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92618#discussion_r454670132
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -930,6 +930,9 @@ self: super: {
>    cabal2nix = generateOptparseApplicativeCompletion "cabal2nix" super.cabal2nix;
>    stack = generateOptparseApplicativeCompletion "stack" super.stack;
>  
> +  # matterhorn needs this
> +  Unique = doJailbreak super.Unique;

thank you for the explanation. sorry if i came off a bit curt. can we merge this in the meantime and i'll try to talk to people about getting it fixed upstream? sometime
