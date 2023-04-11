From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-allauth: 0.51.0 -> 0.54.0
Date: Tue, 11 Apr 2023 21:15:15 +0000
Message-ID: <225769.rc1163342282@nixpkgs.nixlore.dev>
In-Reply-To: <225769.patch.f321bb80524d@nixpkgs.nixlore.dev>
References: <225769@nixpkgs.nixlore.dev> <225769.patch.f321bb80524d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225769#discussion_r1163342282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
> @@ -52,6 +52,6 @@ buildPythonPackage rec {
>      description = "Integrated set of Django applications addressing authentication, registration, account management as well as 3rd party (social) account authentication";
>      homepage = "https://www.intenct.nl/projects/django-allauth";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> +    maintainers = with maintainers; [ SuperSandro2000 derdennisop ];

```suggestion
    maintainers = with maintainers; [ derdennisop ];
```
