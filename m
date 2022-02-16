From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Wed, 16 Feb 2022 16:30:30 +0000
Message-ID: <160067.rc808201116@nixpkgs.nixlore.dev>
In-Reply-To: <160067.rc807768608@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev> <160067.rc807768608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#discussion_r808201116
X-GitHub-Login: SuperSandro2000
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

> Are you really suggesting to remove code comments? Why?

We are not removing any useful comments here, we are not adding unhelpful ones.
They only duplicate information which can already be easily looked at a few lines below and create new questions like what happens if something is used in native, propagatedBuildInputs and tests. Also they add new meta data which needs to be maintained and if bad maintained makes the code harder to understand.
