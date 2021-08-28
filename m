From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remarshal: use toPythonApplication
Date: Sat, 28 Aug 2021 00:18:53 +0000
Message-ID: <135897.rc697774301@nixpkgs.nixlore.dev>
In-Reply-To: <135897.patch.a42f5a0a9f6c@nixpkgs.nixlore.dev>
References: <135897@nixpkgs.nixlore.dev> <135897.patch.a42f5a0a9f6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135897#discussion_r697774301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remarshal/default.nix b/pkgs/development/python-modules/remarshal/default.nix
> @@ -1,15 +1,22 @@
> -{ lib, python3Packages }:
> +{ lib, buildPythonApplication, fetchPypi

```suggestion
```
