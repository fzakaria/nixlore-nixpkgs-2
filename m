From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click-aliases: 1.0.1 -> 1.0.2
Date: Sun, 01 Oct 2023 13:01:31 +0000
Message-ID: <257787.rc1342133173@nixpkgs.nixlore.dev>
In-Reply-To: <257787.patch.2ab8087018e2@nixpkgs.nixlore.dev>
References: <257787@nixpkgs.nixlore.dev> <257787.patch.2ab8087018e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257787#discussion_r1342133173
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-aliases/default.nix b/pkgs/development/python-modules/click-aliases/default.nix
> @@ -3,23 +3,20 @@
> [...]
>  , pytestCheckHook
> +, nix-update-script
>  }:
>  
>  buildPythonPackage rec {
>    pname = "click-aliases";
> -  version = "1.0.1";
> +  version = "1.0.2";

```suggestion
  version = "1.0.2";
  pyproject = true;
```
