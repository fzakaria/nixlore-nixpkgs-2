From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Wed, 16 Feb 2022 11:49:39 +0000
Message-ID: <160155.rc807854626@nixpkgs.nixlore.dev>
In-Reply-To: <160155.patch.a7ca974dbd0c@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev> <160155.patch.a7ca974dbd0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#discussion_r807854626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5054,6 +5062,8 @@ in {
>  
>    minidump = callPackage ../development/python-modules/minidump { };
>  
> +  miniKanren = callPackage ../development/python-modules/miniKanren { };

```suggestion
  minikanren = callPackage ../development/python-modules/minikanren { };
```
also please update pname.
