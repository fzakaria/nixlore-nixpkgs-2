From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refurb: init at 1.7.0
Date: Wed, 28 Sep 2022 22:19:13 +0000
Message-ID: <193309.rc982906803@nixpkgs.nixlore.dev>
In-Reply-To: <193309.patch.7dafcde4520b@nixpkgs.nixlore.dev>
References: <193309@nixpkgs.nixlore.dev> <193309.patch.7dafcde4520b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193309#discussion_r982906803
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15793,6 +15793,8 @@ with pkgs;
>      llvmPackages = llvmPackages_latest;
>    };
>  
> +  refurb = callPackage ../development/tools/refurb { python3 = python310; };

It's the default `python3` version already.
```suggestion
  refurb = callPackage ../development/tools/refurb { };
```
