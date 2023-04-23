From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc961.{aeson,singleton-bool,unliftio-core,lukko,lucid}: Remove unnecessary jailbreaks
Date: Sun, 23 Apr 2023 21:08:50 +0000
Message-ID: <227871.rc1174652736@nixpkgs.nixlore.dev>
In-Reply-To: <227871.rc1174650939@nixpkgs.nixlore.dev>
References: <227871@nixpkgs.nixlore.dev> <227871.rc1174650939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227871#discussion_r1174652736
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -88,23 +86,20 @@ self: super: {
>    # allows base >= 4.18
>    tasty-hedgehog = doDistribute self.tasty-hedgehog_1_4_0_1;
>  
> +  # v0.1.6 forbids base >= 4.18
> +  singleton-bool = assert !(self ? singleton-bool_0_1_7) doDistribute super.singleton-bool_0_1_7;

Ok, I have removed this.
