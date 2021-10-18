From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] barman: 2.12 -> 2.15
Date: Mon, 18 Oct 2021 19:32:14 +0000
Message-ID: <142098.rc731252776@nixpkgs.nixlore.dev>
In-Reply-To: <142098.patch.f1e5d3d84a70@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev> <142098.patch.f1e5d3d84a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098#discussion_r731252776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1414,7 +1414,7 @@ with pkgs;
>  
>    automirror = callPackage ../tools/misc/automirror { };
>  
> -  barman = python3Packages.callPackage ../tools/misc/barman { };
> +  barman = python39Packages.callPackage ../tools/misc/barman { };

```suggestion
  barman = python3Packages.callPackage ../tools/misc/barman { };
```

that is the current default of python3 and should only be changed if it is really necessary.
