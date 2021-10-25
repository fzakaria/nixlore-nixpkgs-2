From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-git: init at 0.10.2
Date: Mon, 25 Oct 2021 12:05:49 +0000
Message-ID: <142789.rc735532455@nixpkgs.nixlore.dev>
In-Reply-To: <142789.patch.412d5729429c@nixpkgs.nixlore.dev>
References: <142789@nixpkgs.nixlore.dev> <142789.patch.412d5729429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142789#discussion_r735532455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -170,7 +170,7 @@ with self; with super; {
>      pythonPackages = self;
>    });
>  
> -  hg-git = callPackage ../development/python-modules/hg-git { };
> +  hg-git = callPackage ../development/python-modules/hg-git/0.8.12.nix { };

```suggestion
  hg-git = callPackage ../development/python-modules/hg-git/0.8.nix { };
```

Is this even used by something? If not just throw it out.
