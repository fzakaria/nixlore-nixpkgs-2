From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonfield: init at 3.1.0
Date: Thu, 24 Dec 2020 21:53:09 +0000
Message-ID: <107536.rc548753595@nixpkgs.nixlore.dev>
In-Reply-To: <107536.patch.0cb6b25f5c20@nixpkgs.nixlore.dev>
References: <107536@nixpkgs.nixlore.dev> <107536.patch.0cb6b25f5c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107536#discussion_r548753595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonfield/default.nix b/pkgs/development/python-modules/jsonfield/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    DJANGO_SETTINGS_MODULE=tests.settings \
> +    pytest #tests/tests.py
> +  '';
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  meta = with stdenv.lib; {
> +    description = "jsonfield is a reusable model field that allows you to store validated JSON, automatically handling serialization to and from the database.";

```suggestion
    description = "Reusable model field that allows you to store validated JSON, automatically handling serialization to and from the database";
```
