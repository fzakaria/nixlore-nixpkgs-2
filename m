From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.criticality-score: init at 1.0.7
Date: Fri, 08 Jan 2021 17:54:15 +0000
Message-ID: <108794.rc554100746@nixpkgs.nixlore.dev>
In-Reply-To: <108794.patch.26573de80c5b@nixpkgs.nixlore.dev>
References: <108794@nixpkgs.nixlore.dev> <108794.patch.26573de80c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108794#discussion_r554100746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1426,6 +1426,8 @@ in {
>  
>    credstash = callPackage ../development/python-modules/credstash { };
>  
> +  criticality_score = callPackage ../development/python-modules/criticality_score { };

```suggestion
  criticality-score = callPackage ../development/python-modules/criticality-score { };
```

Python packages need to follow the pep that converts _ to -.
