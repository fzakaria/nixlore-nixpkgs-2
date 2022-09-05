From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencascade-occt_7-4 init version freeze at 7.4.0p1
Date: Mon, 05 Sep 2022 13:26:56 +0000
Message-ID: <189762.rc962908031@nixpkgs.nixlore.dev>
In-Reply-To: <189762.patch.f35a110c4a96@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev> <189762.patch.f35a110c4a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762#discussion_r962908031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20748,6 +20748,8 @@ with pkgs;
>    };
>    opencascade-occt = callPackage ../development/libraries/opencascade-occt { };
>  
> +  opencascade-occt_7-4 = callPackage ../development/libraries/opencascade-occt_7-4 { };

```suggestion
  opencascade-occt = callPackage ../development/libraries/opencascade-occt { };

  opencascade-occt_7-4 = callPackage ../development/libraries/opencascade-occt/7.4nix { };
```
