From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: 1.26.14 -> 2.0.3
Date: Sun, 09 Jul 2023 14:08:07 +0000
Message-ID: <241825.rc1257489324@nixpkgs.nixlore.dev>
In-Reply-To: <241825.patch.015c8d21aaaa@nixpkgs.nixlore.dev>
References: <241825@nixpkgs.nixlore.dev> <241825.patch.015c8d21aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241825#discussion_r1257489324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -20,12 +20,12 @@
>  
>  buildPythonPackage rec {
>    pname = "urllib3";
> -  version = "1.26.14";
> +  version = "2.0.3";
>    format = "setuptools";

```suggestion
  format = "setuptools";
  
  diabled = pythonOlder "3.7";
```
