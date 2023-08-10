From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.yamlloader: 1.2.2 -> 1.3.2
Date: Thu, 10 Aug 2023 05:14:07 +0000
Message-ID: <248246.rc1289558677@nixpkgs.nixlore.dev>
In-Reply-To: <248246.patch.1f590af6524c@nixpkgs.nixlore.dev>
References: <248246@nixpkgs.nixlore.dev> <248246.patch.1f590af6524c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248246#discussion_r1289558677
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "yamlloader";
> -  version = "1.2.2";
> +  version = "1.3.2";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```
