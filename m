From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovmfvartool: use as a python package
Date: Fri, 09 Sep 2022 16:20:28 +0000
Message-ID: <189869.rc967252448@nixpkgs.nixlore.dev>
In-Reply-To: <189869.patch.448c978c5eba@nixpkgs.nixlore.dev>
References: <189869@nixpkgs.nixlore.dev> <189869.patch.448c978c5eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189869#discussion_r967252448
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6452,6 +6452,8 @@ in {
>  
>    ovh = callPackage ../development/python-modules/ovh { };
>  
> +  ovmfvartool = callPackage ../applications/virtualization/ovmfvartool { };

if it's going to be listed in python-packages.nix, then we should probably also move the file to `python-modules`
```suggestion
  ovmfvartool = callPackage ../development/python-modules/ovmfvartool { };
```
