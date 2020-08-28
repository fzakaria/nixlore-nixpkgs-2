From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 28 Aug 2020 21:52:46 +0000
Message-ID: <95369.rc479550145@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc476197894@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc476197894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r479550145
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1414,6 +1414,42 @@ self: super: {
> [...]
> +
> +  # Needed by Hasura  1.3.1
> +  dependent-map_0_2_4_0 = super.dependent-map_0_2_4_0.override {
> +    dependent-sum = self.dependent-sum_0_4;
> +  };
> +
> +  # Hasura 1.3.1
> +  graphql-engine = (super.graphql-engine.override {

Copying the author of the comment to clarify - both options seem sensible to me.
