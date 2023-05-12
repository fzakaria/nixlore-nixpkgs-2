From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 16:55:00 +0000
Message-ID: <230370.rc1192605057@nixpkgs.nixlore.dev>
In-Reply-To: <230370.patch.8c4466cd3020@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.patch.8c4466cd3020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192605057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webdriver-manager/default.nix b/pkgs/development/python-modules/webdriver-manager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "webdriver_manager";
> +  version = "3.8.6";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
  pname = "webdriver-manager";
  version = "3.8.6";
  format = "setuptools";

  src = fetchPypi {
    pname = "webdriver_manager";
    inherit version;
```
