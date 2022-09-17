From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:56:35 +0000
Message-ID: <191532.rc973612099@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.e1db0a9aa59b@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.e1db0a9aa59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973612099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-annoying/default.nix b/pkgs/development/python-modules/django-annoying/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # Install check fails due to unconfigured django
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = ''
> +      A django application that tries to eliminate annoying things in the
> +      Django framework
> +    '';

```suggestion
    description = "Django application that tries to eliminate annoying things in the
      Django framework";
```
