From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Wed, 15 Mar 2023 09:56:54 +0000
Message-ID: <218587.rc1136799233@nixpkgs.nixlore.dev>
In-Reply-To: <218587.patch.b6629ca28623@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev> <218587.patch.b6629ca28623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#discussion_r1136799233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wagtail/tests.nix b/pkgs/development/python-modules/wagtail/tests.nix
> @@ -0,0 +1,40 @@
> [...]
> +    boto3
> +    django-pattern-library
> +    azure-mgmt-frontdoor
> +  ];
> +
> +  checkPhase = ''
> +    export DJANGO_SETTINGS_MODULE=wagtail.test.settings
> +    ${python3.interpreter} -m django test

```suggestion
    ${python.interpreter} -m django test
```
