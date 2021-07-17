From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editables: cleanup
Date: Sat, 17 Jul 2021 19:29:20 +0000
Message-ID: <130476.rc671734787@nixpkgs.nixlore.dev>
In-Reply-To: <130476.patch.e1f4c57ac0ae@nixpkgs.nixlore.dev>
References: <130476@nixpkgs.nixlore.dev> <130476.patch.e1f4c57ac0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130476#discussion_r671734787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/editables/default.nix b/pkgs/development/python-modules/editables/default.nix
> @@ -20,9 +20,12 @@ buildPythonPackage rec {
> [...]
> +  pythonImportsCheck = [ "editables" ];
> +
>    meta = {
>      description = "Editable installations";
> -    homepage = https://github.com/pfmoore/editables;
> +    maintainers = with maintainers; [ ];
> +    homepage = "https://github.com/pfmoore/editables";
>      license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
