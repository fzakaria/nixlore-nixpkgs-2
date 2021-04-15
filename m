From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 21:29:09 +0000
Message-ID: <119573.rc614403365@nixpkgs.nixlore.dev>
In-Reply-To: <119573.patch.fb46c46761c7@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.patch.fb46c46761c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r614403365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6357,6 +6361,8 @@ in {
>  
>    pysmb = callPackage ../development/python-modules/pysmb { };
>  
> +  pySMART_smartx = callPackage ../development/python-modules/pySMART_smartx { };

```suggestion
  pysmart-smartx = callPackage ../development/python-modules/pysmart-smartx { };
```

Please also rename the pname.
