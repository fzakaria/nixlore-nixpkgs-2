From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumpver: init at 2020.1107 + python.pkgs.lexid
Date: Wed, 25 Nov 2020 23:55:02 +0000
Message-ID: <104761.rc530698795@nixpkgs.nixlore.dev>
In-Reply-To: <104761.patch.faf720d424d4@nixpkgs.nixlore.dev>
References: <104761@nixpkgs.nixlore.dev> <104761.patch.faf720d424d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104761#discussion_r530698795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3361,6 +3361,7 @@ in {
>  
>    leveldb = callPackage ../development/python-modules/leveldb { };
>  
> +  lexid = callPackage ../development/python-modules/lexid { };

```suggestion
  lexid = callPackage ../development/python-modules/lexid { };
  
```
