From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-two-factor-auth: init at 1.15.1
Date: Wed, 12 Apr 2023 15:16:15 +0000
Message-ID: <225770.rc1164286342@nixpkgs.nixlore.dev>
In-Reply-To: <225770.patch.a602da1b8922@nixpkgs.nixlore.dev>
References: <225770@nixpkgs.nixlore.dev> <225770.patch.a602da1b8922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225770#discussion_r1164286342
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-two-factor-auth/default.nix b/pkgs/development/python-modules/django-two-factor-auth/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  # require internet connection
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Complete Two-Factor Authentication for Django.";
> +    homepage = "https://github.com/jazzband/django-two-factor-auth/";

```suggestion
    homepage = "https://github.com/jazzband/django-two-factor-auth";
```
