From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 19:27:50 +0000
Message-ID: <191532.rc973619997@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973612086@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973612086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973619997
X-GitHub-Login: ambroisie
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

Nope, I get a `ModuleNotFoundError` because `django-querysetsequence` is not installed, and not packaged by us.
