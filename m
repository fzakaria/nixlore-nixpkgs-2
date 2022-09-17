From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:56:13 +0000
Message-ID: <191532.rc973612086@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.5a4f2b5a8adf@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.5a4f2b5a8adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973612086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-autocomplete-light/default.nix b/pkgs/development/python-modules/django-autocomplete-light/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    django
> +    six
> +  ];
> +
> +  # Too many un-packaged dependencies
> +  doCheck = false;

Can we disable some tests instead?
