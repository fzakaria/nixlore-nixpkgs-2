From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Mon, 11 Sep 2023 19:53:58 +0000
Message-ID: <252218.rc1322009055@nixpkgs.nixlore.dev>
In-Reply-To: <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1322009055
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7994,6 +7994,8 @@ self: super: with self; {
>  
>    openapi-core = callPackage ../development/python-modules/openapi-core { };
>  
> +  openusd = callPackage ../development/python-modules/openusd { };

```suggestion
  openusd = callPackage ../development/python-modules/openusd {
    alembic = pkgs.alembic;
  };
```
