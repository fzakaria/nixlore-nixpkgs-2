From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-schema-for-humans: 0.27.1 -> 0.31.0
Date: Sat, 24 Apr 2021 06:51:16 +0000
Message-ID: <115114.rc619600696@nixpkgs.nixlore.dev>
In-Reply-To: <115114.patch.ad874457e083@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev> <115114.patch.ad874457e083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114#discussion_r619600696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
> @@ -1,21 +1,19 @@
> [...]
> +, dataclasses
>  , fetchFromGitHub
> -, pythonOlder
>  , hypothesis
> -, dataclasses
> -, hypothesmith
> -, pytestCheckHook
> +, pytest

```suggestion
, pytestCheckHook 
```
