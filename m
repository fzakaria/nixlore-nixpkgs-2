From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.datasette-template-sql: init at 1.0.2
Date: Tue, 06 Jul 2021 00:03:46 +0000
Message-ID: <129072.rc664160686@nixpkgs.nixlore.dev>
In-Reply-To: <129072.patch.bf0aecc0b578@nixpkgs.nixlore.dev>
References: <129072@nixpkgs.nixlore.dev> <129072.patch.bf0aecc0b578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129072#discussion_r664160686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1815,6 +1815,8 @@ in {
>  
>    datasette = callPackage ../development/python-modules/datasette { };
>  
> +  datasette-template-sql = callPackage ../development/python-modules/datasette/template-sql.nix { };

```suggestion
  datasette-template-sql = callPackage ../development/python-modules/datasette-template-sql { };
```

either way is fine.
