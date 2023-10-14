From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-allauth-2fa: init at 0.11.1
Date: Sat, 14 Oct 2023 14:02:13 +0000
Message-ID: <252442.rc1359401865@nixpkgs.nixlore.dev>
In-Reply-To: <252442.patch.72ee8d9f12f9@nixpkgs.nixlore.dev>
References: <252442@nixpkgs.nixlore.dev> <252442.patch.72ee8d9f12f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252442#discussion_r1359401865
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-allauth-2fa/default.nix b/pkgs/development/python-modules/django-allauth-2fa/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "valohai";
> +    repo = "django-allauth-2fa";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-bm2RwhvX2nfhYs74MM0iZl9U2gHgm0lLlh2tuRRcGso=";
> +  };
> +
> +

```suggestion
```
