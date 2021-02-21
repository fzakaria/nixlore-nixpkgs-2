From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Sun, 21 Feb 2021 06:22:04 +0000
Message-ID: <109841.rc579758255@nixpkgs.nixlore.dev>
In-Reply-To: <109841.patch.6bc385a122e1@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev> <109841.patch.6bc385a122e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#discussion_r579758255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-saml/default.nix b/pkgs/development/python-modules/python3-saml/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, isPy3k,
> +isodate, lxml, xmlsec, defusedxml, freezegun }:
> +
> +buildPythonPackage rec {
> +  pname = "python3-saml";
> +  version = "1.10.0";

```suggestion
  version = "1.10.0";
  disabled = !isPy3k;
```
