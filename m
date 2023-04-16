From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-scheduler: init at 0.10.1
Date: Sun, 16 Apr 2023 14:50:58 +0000
Message-ID: <226349.rc1167958543@nixpkgs.nixlore.dev>
In-Reply-To: <226349.patch.e4a9fe6cb236@nixpkgs.nixlore.dev>
References: <226349@nixpkgs.nixlore.dev> <226349.patch.e4a9fe6cb236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226349#discussion_r1167958543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-scheduler/default.nix b/pkgs/development/python-modules/django-scheduler/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    python-dateutil
> +    pytz
> +    icalendar
> +  ];
> +
> +  # test over django test
> +  doCheck = false;
> +

```suggestion
```
