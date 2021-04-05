From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.5.0 -> 3.6.0
Date: Mon, 05 Apr 2021 15:24:55 +0000
Message-ID: <118588.rc607150311@nixpkgs.nixlore.dev>
In-Reply-To: <118588.patch.596e5eed55cb@nixpkgs.nixlore.dev>
References: <118588@nixpkgs.nixlore.dev> <118588.patch.596e5eed55cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118588#discussion_r607150311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -896,6 +896,8 @@ in {
>  
>    backports-datetime-fromisoformat = callPackage ../development/python-modules/backports-datetime-fromisoformat { };
>  
> +  backports_entry-points-selectable = callPackage ../development/python-modules/backports_entry-points-selectable { };

```suggestion
  backports-entry-points-selectable = callPackage ../development/python-modules/backports-entry-points-selectable { };
```

pythonPackages should to follow the PEP that converts _ to -.
