From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-allauth-2fa: init at 0.11.1
Date: Wed, 18 Oct 2023 12:30:15 +0000
Message-ID: <252442.rc1363800634@nixpkgs.nixlore.dev>
In-Reply-To: <252442.rc1359401887@nixpkgs.nixlore.dev>
References: <252442@nixpkgs.nixlore.dev> <252442.rc1359401887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252442#discussion_r1363800634
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-allauth-2fa/default.nix b/pkgs/development/python-modules/django-allauth-2fa/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, qrcode
> +, hatchling
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-allauth-2fa";
> +  version = "0.11.1";
> +  format = "pyproject";

The base branch seems to be out of date.
It should be able to build by rebasing to the master branch.
