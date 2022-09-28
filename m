From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-configurator: init at 2022-08-22
Date: Wed, 28 Sep 2022 22:12:11 +0000
Message-ID: <193372.rc982903270@nixpkgs.nixlore.dev>
In-Reply-To: <193372.patch.ea6b6a46b6eb@nixpkgs.nixlore.dev>
References: <193372@nixpkgs.nixlore.dev> <193372.patch.ea6b6a46b6eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193372#discussion_r982903270
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3406,6 +3406,8 @@ with pkgs;
>      acpidump-all
>      coreboot-utils;
>  
> +  coreboot-configurator = callPackage ../tools/misc/coreboot-configurator { };

```suggestion
  coreboot-configurator = libsForQt5.callPackage ../tools/misc/coreboot-configurator { };
```
