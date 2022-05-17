From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: init at 2.0.0b13
Date: Tue, 17 May 2022 23:36:47 +0000
Message-ID: <173134.rc875352936@nixpkgs.nixlore.dev>
In-Reply-To: <173134.patch.845591e71bfd@nixpkgs.nixlore.dev>
References: <173134@nixpkgs.nixlore.dev> <173134.patch.845591e71bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173134#discussion_r875352936
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yutto/default.nix b/pkgs/tools/misc/yutto/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    aiohttp
> +    aiofiles
> +    biliass
> +    dicttoxml
> +    colorama
> +  ];
> +
> +

```suggestion
  pythonImportsCheck = [ module_name ];
```
See [the documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck) for more information
