From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Home assistant plugins: pysqueezebox and yeelight
Date: Mon, 31 Aug 2020 04:21:02 +0000
Message-ID: <96689.rc479880047@nixpkgs.nixlore.dev>
In-Reply-To: <96689.patch.334cb5fb9a62@nixpkgs.nixlore.dev>
References: <96689@nixpkgs.nixlore.dev> <96689.patch.334cb5fb9a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96689#discussion_r479880047
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchPypi, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  pname = "pysqueezebox";
> +  version = "0.4.0";

```suggestion
  version = "0.4.0";
  disabled = pythonOlder "3.6";
```
