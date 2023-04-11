From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-allauth: 0.51.0 -> 0.54.0
Date: Tue, 11 Apr 2023 18:02:28 +0000
Message-ID: <225769.rc1163161552@nixpkgs.nixlore.dev>
In-Reply-To: <225769.patch.f321bb80524d@nixpkgs.nixlore.dev>
References: <225769@nixpkgs.nixlore.dev> <225769.patch.f321bb80524d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225769#discussion_r1163161552
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
> @@ -51,7 +51,8 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Integrated set of Django applications addressing authentication, registration, account management as well as 3rd party (social) account authentication";
>      homepage = "https://www.intenct.nl/projects/django-allauth";
> +    changelog = "https://github.com/pennersr/django-allauth/blob/${version}/ChangeLog.rst";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> +    maintainers = with maintainers; [ SuperSandro2000 DerDennisOP ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 derdennisop ];
```
