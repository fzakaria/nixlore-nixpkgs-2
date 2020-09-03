From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Thu, 03 Sep 2020 19:09:00 +0000
Message-ID: <95369.rc483196910@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r483196910
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
> @@ -76,6 +76,15 @@ self: super: {
> [...]
>  
> +  insert-ordered-containers = super.insert-ordered-containers.override {
> +    optics-core = self.optics-core_0_3_0_1;
> +    optics-extra = self.optics-extra_0_3.override {
> +      optics-core = self.optics-core_0_3_0_1;
> +    };
> +  };
> +

```suggestion

  # Jailbreaking because monoidal-containers hasn‘t bumped it's base dependency for 8.10.
```
