From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Wed, 15 Mar 2023 10:00:48 +0000
Message-ID: <218587.rc1136804570@nixpkgs.nixlore.dev>
In-Reply-To: <218587.patch.5f25c053fabe@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev> <218587.patch.5f25c053fabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#discussion_r1136804570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wagtail-localize/default.nix b/pkgs/development/python-modules/wagtail-localize/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, django-rq
> +, fetchFromGitHub
> +, flit-core
> +, freezegun
> +, google-cloud-translate
> +, lib
> +, polib
> +, python3

```suggestion
, python
```
