From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-webpush: init at 0.3.4
Date: Sat, 14 Oct 2023 01:18:35 +0000
Message-ID: <258404.rc1359025318@nixpkgs.nixlore.dev>
In-Reply-To: <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
References: <258404@nixpkgs.nixlore.dev> <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258404#discussion_r1359025318
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-webpush/default.nix b/pkgs/development/python-modules/django-webpush/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, buildPythonPackage
> +, django
> +, fetchFromGitHub
> +, python

```suggestion
```
Please remove an unused input.
