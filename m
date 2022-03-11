From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbx: 0.4.1
Date: Fri, 11 Mar 2022 22:52:49 +0000
Message-ID: <163709.rc825176902@nixpkgs.nixlore.dev>
In-Reply-To: <163709.patch.1014654bfaaf@nixpkgs.nixlore.dev>
References: <163709@nixpkgs.nixlore.dev> <163709.patch.1014654bfaaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163709#discussion_r825176902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/path/default.nix b/pkgs/development/python-modules/path/default.nix
> @@ -12,12 +12,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "9f2169633403aa0423f6ec000e8701dd1819526c62465f5043952f92527fea0f";
> +    sha256 = "u2Ka79hoJb8hyLz6D4aRpuWr3D5D1Qtib+aqxbE/YLc=";
>    };
>  
>    checkInputs = [ pytestCheckHook pytest-flake8 glibcLocales packaging ];

```suggestion
  checkInputs = [ pytestCheckHook glibcLocales packaging ];
```
we shouldn't do lint tests.
