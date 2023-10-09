From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-webpush: init at 0.3.4
Date: Mon, 09 Oct 2023 03:12:20 +0000
Message-ID: <258404.rc1349833980@nixpkgs.nixlore.dev>
In-Reply-To: <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
References: <258404@nixpkgs.nixlore.dev> <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258404#discussion_r1349833980
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-webpush/default.nix b/pkgs/development/python-modules/django-webpush/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "webpush"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Django-Webpush is a Package made for integrating and sending Web Push Notification in Django Application.";
> +    homepage = "https://github.com/safwanrahman/django-webpush/";
> +    changelog = "https://github.com/safwanrahman/django-webpush/releases/tag/${src.rev}";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
https://github.com/safwanrahman/django-webpush/blob/0561306f133619297d7d66dd683690edf55cf325/README.md?plain=1#L211
