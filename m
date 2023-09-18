From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fschat: init at 0.2.28
Date: Mon, 18 Sep 2023 06:36:56 +0000
Message-ID: <250918.rc1328293574@nixpkgs.nixlore.dev>
In-Reply-To: <250918.patch.2cdff5b22459@nixpkgs.nixlore.dev>
References: <250918@nixpkgs.nixlore.dev> <250918.patch.2cdff5b22459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250918#discussion_r1328293574
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3707,6 +3707,8 @@ self: super: with self; {
>  
>    fastcache = callPackage ../development/python-modules/fastcache { };
>  
> +  fastchat = callPackage ../development/python-modules/fastchat { };

```suggestion
  fschat = callPackage ../development/python-modules/fschat { };
```
I think we should rename an attribute name and a file name, too.
