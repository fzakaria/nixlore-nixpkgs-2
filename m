From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Mon, 22 Nov 2021 14:19:48 +0000
Message-ID: <146994.rc754321568@nixpkgs.nixlore.dev>
In-Reply-To: <146994.rc754286062@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.rc754286062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r754321568
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10169,6 +10169,8 @@ in {
>  
>    yamale = callPackage ../development/python-modules/yamale { };
>  
> +  yamlfix = callPackage ../development/python-modules/yamlfix { };

It can be used as both:

As a command line tool:

```bash
$: yamlfix file.yaml
```

As a library:

```python
from yamlfix import fix_files

fix_files(['file.py'])
```

Does that still imply that a change is needed?
