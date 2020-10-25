From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: patch updates
Date: Sun, 25 Oct 2020 12:38:36 +0000
Message-ID: <101636.rc511591701@nixpkgs.nixlore.dev>
In-Reply-To: <101636.patch.9bd265b70e5a@nixpkgs.nixlore.dev>
References: <101636@nixpkgs.nixlore.dev> <101636.patch.9bd265b70e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101636#discussion_r511591701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -13,11 +13,11 @@
>  
>  buildPythonPackage rec {
>    pname =  "boto3";
> -  version = "1.15.9"; # N.B: if you change this, change botocore too
> +  version = "1.15.18"; # N.B: if you change this, change botocore too

```suggestion
  version = "1.15.18"; # N.B: if you change this, change boto3 and awscli to a matching version
```
