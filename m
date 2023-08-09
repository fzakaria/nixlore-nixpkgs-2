From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyunpack: init at 0.3
Date: Wed, 09 Aug 2023 08:18:57 +0000
Message-ID: <190968.rc1288124654@nixpkgs.nixlore.dev>
In-Reply-To: <190968.patch.2644f7e83c3e@nixpkgs.nixlore.dev>
References: <190968@nixpkgs.nixlore.dev> <190968.patch.2644f7e83c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190968#discussion_r1288124654
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7861,6 +7861,8 @@ self: super: with self; {
>  
>    pyutil = callPackage ../development/python-modules/pyutil { };
>  
> +  pyunpack = callPackage ../development/python-modules/pyunpack { };

```suggestion
  pyunpack = callPackage ../development/python-modules/pyunpack { };

  pyutil = callPackage ../development/python-modules/pyutil { };
```
Please sort by alphabetical order.
