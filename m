From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-allauth-2fa: init at 0.11.1
Date: Sat, 14 Oct 2023 14:01:49 +0000
Message-ID: <252442.rc1359401743@nixpkgs.nixlore.dev>
In-Reply-To: <252442.patch.72ee8d9f12f9@nixpkgs.nixlore.dev>
References: <252442@nixpkgs.nixlore.dev> <252442.patch.72ee8d9f12f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252442#discussion_r1359401743
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-allauth-2fa/default.nix b/pkgs/development/python-modules/django-allauth-2fa/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "allauth_2fa"
> +  ];
> +
> +  meta = with lib; {
> +    description = "django-allauth-2fa adds two-factor authentication to django-allauth";

```suggestion
    description = "Two-factor authentication for django-allauth";
```
> For brevity, don’t repeat the name of package — just describe what it does.

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
