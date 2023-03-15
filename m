From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Wed, 15 Mar 2023 23:37:59 +0000
Message-ID: <218587.c1470983236@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#issuecomment-1470983236
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error when trying `nix run nixpkgs#nixpkgs-review pr 218587`
```
error: Function called without required argument "django_modelcluster" at /home/gabriel/.cache/nixpkgs-review/pr-218587/nixpkgs/pkgs/development/python-modules/wagtail/default.nix:7, did you mean "django-modelcluster"?

```
