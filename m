From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload-ng: init at 0.5.0b3.dev72
Date: Wed, 24 May 2023 09:39:04 +0000
Message-ID: <233100.rc1203800894@nixpkgs.nixlore.dev>
In-Reply-To: <233100.patch.c3c5ebb8a70d@nixpkgs.nixlore.dev>
References: <233100@nixpkgs.nixlore.dev> <233100.patch.c3c5ebb8a70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233100#discussion_r1203800894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-themes2/default.nix b/pkgs/development/python-modules/flask-themes2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "Flask-Themes2";
> +  version = "1.0.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
  pname = "flask-themes2";
  version = "1.0.0";
  format = "setuptools";

  disabled = pythonOlder "3.8";

  src = fetchPypi {
    pname = "Flask-Themes2";
    inherit version;
```
