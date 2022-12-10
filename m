From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-elasticsearch-dsl: init at 7.2.2
Date: Sat, 10 Dec 2022 02:10:51 +0000
Message-ID: <192000.rc1044947540@nixpkgs.nixlore.dev>
In-Reply-To: <192000.patch.8d7afb33e603@nixpkgs.nixlore.dev>
References: <192000@nixpkgs.nixlore.dev> <192000.patch.8d7afb33e603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192000#discussion_r1044947540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-elasticsearch-dsl/default.nix b/pkgs/development/python-modules/django-elasticsearch-dsl/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "7.2.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/django-es/django-elasticsearch-dsl/archive/refs/tags/${version}.tar.gz";
> +    sha256 = "sha256-/aZchTj4EM+QH42yQrPleo4cKu185DvYB2T/9k9M5/s=";
> +  };
> +
> +  buildInputs = [ setuptools-scm ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
```
