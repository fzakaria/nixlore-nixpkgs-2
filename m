From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Wed, 15 Mar 2023 09:58:14 +0000
Message-ID: <218587.rc1136800835@nixpkgs.nixlore.dev>
In-Reply-To: <218587.patch.4d5b27458b0d@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev> <218587.patch.4d5b27458b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#discussion_r1136800835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-frontdoor/default.nix b/pkgs/development/python-modules/azure-mgmt-frontdoor/default.nix
> @@ -0,0 +1,36 @@
> +{ azure-common
> +, azure-mgmt-core
> +, buildPythonPackage
> +, fetchPypi
> +, lib
> +, msrest
> +, msrestazure
> +}: buildPythonPackage rec {

```suggestion
}:

buildPythonPackage rec {
```
