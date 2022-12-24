From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 02:19:45 +0000
Message-ID: <207420.rc1056715683@nixpkgs.nixlore.dev>
In-Reply-To: <207420.r1229495719@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.r1229495719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056715683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-admin-sortable2/2.nix b/pkgs/development/python-modules/django-admin-sortable2/2.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pythonImportsCheck = [ "adminsortable2" ];
> +
> +  # Tests are very slow (end-to-end with playwright)
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "Generic drag-and-drop ordering for objects in the Django admin interface (Django >= 4.0 version)";

```suggestion
    description = "Generic drag-and-drop ordering for objects in the Django admin interface";
```
