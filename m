From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.packaging: 20.9 -> 21.3
Date: Sun, 14 Nov 2021 12:53:26 +0000
Message-ID: <145735.rc748850449@nixpkgs.nixlore.dev>
In-Reply-To: <145735.patch.29276e2dfd4e@nixpkgs.nixlore.dev>
References: <145735@nixpkgs.nixlore.dev> <145735.patch.29276e2dfd4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145735#discussion_r748850449
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packaging/default.nix b/pkgs/development/python-modules/packaging/default.nix
> @@ -10,12 +10,12 @@
>  
>  buildPythonPackage rec {
>    pname = "packaging";
> -  version = "20.9";
> +  version = "21.2";
>    format = "pyproject";

```suggestion
  version = "21.2";
  format = "pyproject";
  
  disabled = pythonOlder "3.6";
```

see https://github.com/pypa/packaging/blob/main/setup.py#L50
