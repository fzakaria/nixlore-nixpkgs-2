From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-shortuuidfield: init at 0.1.3
Date: Wed, 12 Apr 2023 02:06:03 +0000
Message-ID: <225789.rc1163489577@nixpkgs.nixlore.dev>
In-Reply-To: <225789.patch.970fcb4aa147@nixpkgs.nixlore.dev>
References: <225789@nixpkgs.nixlore.dev> <225789.patch.970fcb4aa147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225789#discussion_r1163489577
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-shortuuidfield/default.nix b/pkgs/development/python-modules/django-shortuuidfield/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "shortuuidfield"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Short UUIDField for Django. Good for use in urls & file names.";

```suggestion
    description = "Short UUIDField for Django. Good for use in urls & file names";
```
