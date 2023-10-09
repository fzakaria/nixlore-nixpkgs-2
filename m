From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-webpush: init at 0.3.4
Date: Mon, 09 Oct 2023 03:10:42 +0000
Message-ID: <258404.rc1349833612@nixpkgs.nixlore.dev>
In-Reply-To: <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
References: <258404@nixpkgs.nixlore.dev> <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258404#discussion_r1349833612
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-webpush/default.nix b/pkgs/development/python-modules/django-webpush/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "webpush"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Django-Webpush is a Package made for integrating and sending Web Push Notification in Django Application.";

```suggestion
    description = "A Package made for integrating and sending Web Push Notification in Django Application";
```
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
