From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] staticjinja: 1.0.1 -> 2.1.0, add version test
Date: Tue, 15 Jun 2021 00:33:55 +0000
Message-ID: <126690.rc651364530@nixpkgs.nixlore.dev>
In-Reply-To: <126690.patch.d9e92c922fbc@nixpkgs.nixlore.dev>
References: <126690@nixpkgs.nixlore.dev> <126690.patch.d9e92c922fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126690#discussion_r651364530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -8,19 +8,22 @@
>  , pytestCheckHook
>  , pytest-check
>  , markdown
> +
> +, testVersion

```suggestion
, markdown
, testVersion
```
