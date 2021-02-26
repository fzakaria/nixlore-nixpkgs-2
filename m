From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.12 -> 1.19.15
Date: Fri, 26 Feb 2021 19:40:38 +0000
Message-ID: <114398.rc583874966@nixpkgs.nixlore.dev>
In-Reply-To: <114398.patch.b4ac1d78fa80@nixpkgs.nixlore.dev>
References: <114398@nixpkgs.nixlore.dev> <114398.patch.b4ac1d78fa80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114398#discussion_r583874966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -13,11 +13,11 @@
>  
>  buildPythonPackage rec {
>    pname = "boto3";
> -  version = "1.17.12"; # N.B: if you change this, change botocore too
> +  version = "1.17.16"; # N.B: if you change this, change botocore too

```suggestion
  version = "1.17.16"; # N.B: if you change this, change botocore and awscli to a matching version
```
