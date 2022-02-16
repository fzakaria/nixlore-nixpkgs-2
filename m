From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Wed, 16 Feb 2022 12:05:56 +0000
Message-ID: <160067.rc807870975@nixpkgs.nixlore.dev>
In-Reply-To: <160067.rc807768608@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev> <160067.rc807768608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#discussion_r807870975
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-widget-tweaks/default.nix b/pkgs/development/python-modules/django-widget-tweaks/default.nix
> @@ -1,4 +1,16 @@
> [...]
> +
> +# native
> +, setuptools-scm
> +
> +# propagated
> +, django
> +
> +# tests

Are you really suggesting to *remove* code comments? Why?
