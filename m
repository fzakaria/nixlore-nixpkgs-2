From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-webpush: init at 0.3.4
Date: Sun, 01 Oct 2023 17:39:57 +0000
Message-ID: <258404.rc1342165945@nixpkgs.nixlore.dev>
In-Reply-To: <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
References: <258404@nixpkgs.nixlore.dev> <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258404#discussion_r1342165945
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-webpush/default.nix b/pkgs/development/python-modules/django-webpush/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [
> +    "webpush"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Django-Webpush is a Package made for integrating and sending Web Push Notification in Django Application.";
> +    homepage = "https://github.com/safwanrahman/django-webpush/";
> +    changelog = "https://github.com/safwanrahman/django-webpush/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/safwanrahman/django-webpush/releases/tag/${src.rev}";
```
