From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.redshift-connector: init at 2.0.910
Date: Sat, 28 Jan 2023 19:13:20 +0000
Message-ID: <213053.rc1089796832@nixpkgs.nixlore.dev>
In-Reply-To: <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
References: <213053@nixpkgs.nixlore.dev> <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213053#discussion_r1089796832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, pytz
> +, requests
> +, scramp
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "redshift-connector";
> +  version = "2.0.910";

```suggestion
  version = "2.0.910";
  format = "setuptools";
```

Set an explicit format for python builds.
