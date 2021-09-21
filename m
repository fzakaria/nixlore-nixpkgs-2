From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [DRAFT] onlyoffice-documentserver-bin: init at 7.0.1
Date: Tue, 21 Sep 2021 18:26:31 +0000
Message-ID: <138818.rc713310392@nixpkgs.nixlore.dev>
In-Reply-To: <138818.patch.ada7d7535cf4@nixpkgs.nixlore.dev>
References: <138818@nixpkgs.nixlore.dev> <138818.patch.ada7d7535cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138818#discussion_r713310392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7811,6 +7811,8 @@ with pkgs;
>  
>    onlykey = callPackage ../tools/security/onlykey { node_webkit = nwjs; };
>  
> +  onlyoffice-documentserver-bin = callPackage ../servers/onlyoffice-documentserver-bin { };

```suggestion
  onlyoffice-documentserver = callPackage ../servers/onlyoffice-documentserver { };
```
We are not doing that if there is only one package to choose from.
