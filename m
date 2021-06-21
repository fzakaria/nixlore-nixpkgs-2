From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlint: init at 0.15.1
Date: Mon, 21 Jun 2021 07:19:47 +0000
Message-ID: <127625.rc655132292@nixpkgs.nixlore.dev>
In-Reply-To: <127625.rc655102556@nixpkgs.nixlore.dev>
References: <127625@nixpkgs.nixlore.dev> <127625.rc655102556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127625#discussion_r655132292
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1535,6 +1535,8 @@ in
>  
>    gitless = callPackage ../applications/version-management/gitless { python = python3; };
>  
> +  gitlint = python3Packages.callPackage ../tools/misc/gitlint { };

I guess you could optionally add
```suggestion
  gitlint = python3Packages.gitlint;
```
but the primary package definition should be in python-packages.nix.
