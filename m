From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-debug-toolbar: init at 3.2.2
Date: Wed, 27 Oct 2021 15:28:39 +0000
Message-ID: <137662.rc737591449@nixpkgs.nixlore.dev>
In-Reply-To: <137662.rc726501501@nixpkgs.nixlore.dev>
References: <137662@nixpkgs.nixlore.dev> <137662.rc726501501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137662#discussion_r737591449
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    flake8
> +    html5lib
> +    isort
> +    selenium
> +    tox
> +    black
> +    python
> +    sqlite

yeah i missed adding the other tests from the makefile. i'll see if i'm successful in adding them otherwise i'll follow your suggestion.
