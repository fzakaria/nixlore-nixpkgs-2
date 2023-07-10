From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 10 Jul 2023 00:28:34 +0000
Message-ID: <238378.rc1257585725@nixpkgs.nixlore.dev>
In-Reply-To: <238378@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1257585725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omorfi-python/default.nix b/pkgs/development/python-modules/omorfi-python/default.nix
> @@ -0,0 +1,23 @@
> +{ python3Packages
> +, lib

```suggestion
{ buildPythonPackage
, lib
```
using python3Packages inside of python3Packages is strictly forbidden
