From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cqrlog: init at 2.5.2
Date: Wed, 17 Feb 2021 20:14:55 +0000
Message-ID: <113228.rc577913512@nixpkgs.nixlore.dev>
In-Reply-To: <113228.patch.055345eb8938@nixpkgs.nixlore.dev>
References: <113228@nixpkgs.nixlore.dev> <113228.patch.055345eb8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113228#discussion_r577913512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21516,6 +21516,8 @@ in
>      python3Packages = python37Packages;
>    };
>  
> +  cqrlog = callPackage ../applications/radio/cqrlog {};

```suggestion
  cqrlog = callPackage ../applications/radio/cqrlog { };
```
