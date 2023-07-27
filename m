From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-ordered-model: init at 3.7.4
Date: Thu, 27 Jul 2023 06:31:25 +0000
Message-ID: <245371.rc1275791781@nixpkgs.nixlore.dev>
In-Reply-To: <245371.patch.39b79c104f9e@nixpkgs.nixlore.dev>
References: <245371@nixpkgs.nixlore.dev> <245371.patch.39b79c104f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245371#discussion_r1275791781
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ordered-model/default.nix b/pkgs/development/python-modules/django-ordered-model/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pythonImportsCheck = [ "ordered_model" ];
> +
> +  meta = with lib; {
> +    description = "Allow models to be ordered and provide a simple admin interface for reordering them.";
> +    homepage = "https://github.com/django-ordered-model/django-ordered-model";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ jluttine ];
> +    platforms = platforms.linux;

```suggestion
```
There seems to be no OS restriction.
https://github.com/django-ordered-model/django-ordered-model/blob/7b9c89f75acc8216e45931e29ca7c1e360802ff7/setup.py#L31
