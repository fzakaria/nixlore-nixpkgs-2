From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] python3.pkgs.django-bower: init at 5.2.0
Date: Sun, 16 Apr 2023 00:41:47 +0000
Message-ID: <226345.rc1167672999@nixpkgs.nixlore.dev>
In-Reply-To: <226345.patch.10a3f6d33a1f@nixpkgs.nixlore.dev>
References: <226345@nixpkgs.nixlore.dev> <226345.patch.10a3f6d33a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226345#discussion_r1167672999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-scheduler/default.nix b/pkgs/development/python-modules/django-scheduler/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = [
> +    django
> +    python-dateutil
> +    pytz
> +    icalendar
> +  ];
> +
> +  #Test is depricated

```suggestion
  # Test is deprecated
```
but you don't mean ``python setup.py test``?
