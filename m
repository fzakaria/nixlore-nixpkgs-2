From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oracledb: init at 1.2.2
Date: Wed, 22 Feb 2023 03:39:56 +0000
Message-ID: <217491.rc1113794552@nixpkgs.nixlore.dev>
In-Reply-To: <217491.patch.a0c476cbeb80@nixpkgs.nixlore.dev>
References: <217491@nixpkgs.nixlore.dev> <217491.patch.a0c476cbeb80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217491#discussion_r1113794552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oracledb/default.nix b/pkgs/development/python-modules/oracledb/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-3Z9jCE5EZCtISkay/PtPySHzn6z0lKG6sAYo+mQJ9Pw=";
> +  };
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
