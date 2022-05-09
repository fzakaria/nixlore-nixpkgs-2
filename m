From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-sequoia: init 91.4.1+1.2.1
Date: Mon, 09 May 2022 13:47:11 +0000
Message-ID: <153590.rc868033937@nixpkgs.nixlore.dev>
In-Reply-To: <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev> <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590#discussion_r868033937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9536,6 +9536,8 @@ with pkgs;
>      pythonPackages = python3Packages;
>    };
>  
> +  sequoia-octopus-librnp = callPackage ../tools/security/sequoia/octopus-librnp.nix { };

```suggestion
  sequoia-octopus-librnp = callPackage ../tools/security/sequoia/octopus-librnp { };
```
