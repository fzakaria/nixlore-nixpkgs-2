From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 04 Aug 2021 13:26:11 +0000
Message-ID: <119719.rc682613591@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.87eaa6260ea8@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.87eaa6260ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r682613591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-formtools/default.nix b/pkgs/development/python-modules/django-formtools/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    python -m django test --settings=tests.settings
> +  '';
> +
> +  meta = {
> +    description = "A set of high-level abstractions for Django forms";
> +    homepage = "https://github.com/jazzband/django-formtools";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ greizgh schmittlauch ];

```suggestion
  meta = with lib; {
    description = "A set of high-level abstractions for Django forms";
    homepage = "https://github.com/jazzband/django-formtools";
    license = licenses.bsd3;
    maintainers = with maintainers; [ greizgh schmittlauch ];
```
