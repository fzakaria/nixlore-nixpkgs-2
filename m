From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 25 Aug 2020 06:10:30 +0000
Message-ID: <95369.rc476199619@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r476199619
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1414,6 +1414,42 @@ self: super: {
> [...]
> +  graphql-engine = (super.graphql-engine.override {
> +     immortal = self.immortal_0_2_2_1;
> +     dependent-map = self.dependent-map_0_2_4_0;
> +     dependent-sum = self.dependent-sum_0_4;
> +     witherable = self.witherable_0_3_2;
> +  }).overrideDerivation(d: rec {
> +     # version in cabal file is invalid
> +     version = "1.3.1-beta1";

What makes you say that the version number would be invalid? If I'm not mistaken, then it's `1.0.0`, which looks like a perfectly valid version number.
