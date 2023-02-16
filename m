From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy_models.*: add Croatian, Korean, Finnish and Ukrainian language models
Date: Thu, 16 Feb 2023 20:07:51 +0000
Message-ID: <215176.rc1108973633@nixpkgs.nixlore.dev>
In-Reply-To: <215176.patch.3698eb68a7f6@nixpkgs.nixlore.dev>
References: <215176@nixpkgs.nixlore.dev> <215176.patch.3698eb68a7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215176#discussion_r1108973633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10758,7 +10764,9 @@ self: super: with self; {
>  
>    spacy-loggers = callPackage ../development/python-modules/spacy-loggers { };
>  
> -  spacy_models = callPackage ../development/python-modules/spacy/models.nix { };
> +  spacy_models = callPackage ../development/python-modules/spacy/models.nix {
> +    protobuf = self.protobuf;
> +  };

```suggestion
  spacy_models = callPackage ../development/python-modules/spacy/models.nix { };
```
