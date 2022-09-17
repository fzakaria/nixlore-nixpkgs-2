From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 19:13:33 +0000
Message-ID: <191532.rc973618810@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973612086@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973612086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973618810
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

Did not investigate this question. Will come back to you once I have checked.
