From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Fri, 25 Sep 2020 15:58:45 +0000
Message-ID: <98767.rc495084127@nixpkgs.nixlore.dev>
In-Reply-To: <98767.patch.395154b214ef@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.patch.395154b214ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r495084127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-deviation/default.nix b/pkgs/development/python-modules/dbus-deviation/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    setuptools-pep8
> +    sphinx
> +  ];
> +
> +  meta = {
> +    homepage = "https://pypi.org/project/dbus-deviation/";
> +    description = "a project for parsing D-Bus introspection XML and processing it in various ways";
> +    license = lib.licenses.lgpl2Plus;

```suggestion
    license = lib.licenses.lgpl21Plus;
```

according to https://tecnocode.co.uk/dbus-deviation/
