From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-parler: init at 2.3
Date: Sun, 16 Apr 2023 00:53:01 +0000
Message-ID: <226375.rc1167673720@nixpkgs.nixlore.dev>
In-Reply-To: <226375.patch.6d1315c89653@nixpkgs.nixlore.dev>
References: <226375@nixpkgs.nixlore.dev> <226375.patch.6d1315c89653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226375#discussion_r1167673720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-parler/default.nix b/pkgs/development/python-modules/django-parler/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    django
> +  ];
> +
> +  #tests depricated
> +  doCheck = false;

please try to run the tests https://github.com/django-parler/django-parler/tree/master/parler/tests
