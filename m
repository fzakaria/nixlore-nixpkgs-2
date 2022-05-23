From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python310Packages.django-guardian:_normalise_at?= =?utf-8?q?tr,_add_pythonImportsC=E2=80=A6?=
Date: Mon, 23 May 2022 19:28:00 +0000
Message-ID: <173552.rc879800750@nixpkgs.nixlore.dev>
In-Reply-To: <173552.patch.6db12559ee51@nixpkgs.nixlore.dev>
References: <173552@nixpkgs.nixlore.dev> <173552.patch.6db12559ee51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173552#discussion_r879800750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-guardian/default.nix b/pkgs/development/python-modules/django-guardian/default.nix
> @@ -11,12 +17,21 @@ buildPythonPackage rec {
> [...]
> +  pythonImportsCheck = [ "guardian" ];
> +
>    meta = with lib; {
>      description = "Per object permissions for Django";
>      homepage = "https://github.com/django-guardian/django-guardian";
> -    license = [ licenses.mit licenses.bsd2 ];
> +    license = with licenses; [ mit bsd2 ];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 ];
```
