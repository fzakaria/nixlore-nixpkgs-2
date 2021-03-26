From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphia: init at 2.2
Date: Fri, 26 Mar 2021 16:23:22 +0000
Message-ID: <117606.rc602428102@nixpkgs.nixlore.dev>
In-Reply-To: <117606.patch.dcfaa98677c1@nixpkgs.nixlore.dev>
References: <117606@nixpkgs.nixlore.dev> <117606.patch.dcfaa98677c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117606#discussion_r602428102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14081,6 +14081,8 @@ in
>  
>    ghcid = haskellPackages.ghcid.bin;
>  
> +  graphia = callPackage ../applications/science/misc/graphia { };

```suggestion
  graphia = libsForQt5.callPackage ../applications/science/misc/graphia { };
```
