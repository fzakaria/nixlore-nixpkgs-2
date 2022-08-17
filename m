From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmc: init at 5.63.0
Date: Wed, 17 Aug 2022 23:55:09 +0000
Message-ID: <181597.rc948535844@nixpkgs.nixlore.dev>
In-Reply-To: <181597.patch.298cf4496e4d@nixpkgs.nixlore.dev>
References: <181597@nixpkgs.nixlore.dev> <181597.patch.298cf4496e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181597#discussion_r948535844
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33889,6 +33889,8 @@ with pkgs;
>  
>    boogie = dotnetPackages.Boogie;
>  
> +  cbmc = callPackage ../applications/science/logic/cbmc {};

```suggestion
  cbmc = callPackage ../applications/science/logic/cbmc { };
```
