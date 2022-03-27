From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Sun, 27 Mar 2022 14:31:47 +0000
Message-ID: <165871.rc835916226@nixpkgs.nixlore.dev>
In-Reply-To: <165871.patch.441eaf829267@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.patch.441eaf829267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r835916226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4088,6 +4088,10 @@ in {
>  
>    iocapture = callPackage ../development/python-modules/iocapture { };
>  
> +  ionhash = callPackage ../development/python-modules/ionhash { };
> +
> +  ion-python = callPackage ../development/python-modules/ion-python { };

```suggestion
  amazon-ion = callPackage ../development/python-modules/amazon-ion { };
```
