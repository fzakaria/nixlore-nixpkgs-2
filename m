From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 15:59:51 +0000
Message-ID: <96638.rc479786357@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479703773@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479703773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479786357
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -653,6 +653,8 @@ in {
>  
>    databricks-cli = callPackage ../development/python-modules/databricks-cli { };
>  
> +  databricks-connect = callPackage ../development/python-modules/databricks-connect { };

sorry, thought it was what you had before, but it was probably:
```
    jdk = pkgs.openjdk;
```
