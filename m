From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aspy-refactor-imports: init at 3.0.1
Date: Sun, 27 Mar 2022 12:45:36 +0000
Message-ID: <165653.rc835902304@nixpkgs.nixlore.dev>
In-Reply-To: <165653.patch.d3face8ec4e6@nixpkgs.nixlore.dev>
References: <165653@nixpkgs.nixlore.dev> <165653.patch.d3face8ec4e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165653#discussion_r835902304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aspy-refactor-imports/default.nix b/pkgs/development/python-modules/aspy-refactor-imports/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aspy-refactor-imports";
> +  version = "3.0.1";
> +
> +  disabled = pythonOlder "3.7";

```suggestion
  version = "3.0.1";
  disabled = pythonOlder "3.7";

```
