From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Mon, 09 May 2022 12:54:43 +0000
Message-ID: <163964.rc867980296@nixpkgs.nixlore.dev>
In-Reply-To: <163964.patch.84ed70a789f8@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.patch.84ed70a789f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r867980296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reqif/default.nix b/pkgs/development/python-modules/reqif/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, dataclasses
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "reqif";
> +  version = "0.0.8";
> +  format = "pyproject"; # when fetchFromGitHub

```suggestion
  format = "pyproject";
```
