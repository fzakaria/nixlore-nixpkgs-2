From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.7.0 -> 1.8.1
Date: Thu, 04 May 2023 11:07:28 +0000
Message-ID: <229854.rc1184869569@nixpkgs.nixlore.dev>
In-Reply-To: <229854.patch.d3995903e5f5@nixpkgs.nixlore.dev>
References: <229854@nixpkgs.nixlore.dev> <229854.patch.d3995903e5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229854#discussion_r1184869569
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "boto3";
> -  version = "1.26.79"; # N.B: if you change this, change botocore and awscli to a matching version
> +  version = "1.26.111";

```suggestion
  version = "1.26.111"; # N.B: if you change this, change botocore and awscli to a matching version
```
