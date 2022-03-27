From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reorder-python-imports: init at 3.0.1
Date: Sun, 27 Mar 2022 12:48:45 +0000
Message-ID: <165655.rc835902718@nixpkgs.nixlore.dev>
In-Reply-To: <165655.patch.c6a3e3722863@nixpkgs.nixlore.dev>
References: <165655@nixpkgs.nixlore.dev> <165655.patch.c6a3e3722863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165655#discussion_r835902718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reorder-python-imports/default.nix b/pkgs/development/python-modules/reorder-python-imports/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "reorder_python_imports";
> +  version = "3.0.1";
> +
> +  disabled = pythonOlder "3.7";
> +  src = fetchFromGitHub {
> +    owner = "asottile";
> +    repo = pname;

```suggestion
  pname = "reorder-python-imports";
  version = "3.0.1";

  disabled = pythonOlder "3.7";
  src = fetchFromGitHub {
    owner = "asottile";
    repo = "reorder_python_imports";
```
