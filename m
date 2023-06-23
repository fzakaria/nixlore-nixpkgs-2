From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Fri, 23 Jun 2023 11:54:06 +0000
Message-ID: <239349.rc1239727331@nixpkgs.nixlore.dev>
In-Reply-To: <239349.rc1239714788@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.rc1239714788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1239727331
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  pytestFlagsArray = [
> +    "test"
> +  ];
> +
> +  format = "setuptools";
> +
> +  doCheck = true;
> +

I've never heard of `pythonImportsCheck`, so I don't know. Doing some reading, it sounds like it's a tool for [sanity checking a python package that doesn't have unit tests](https://github.com/jfly/nixpkgs/blob/0ab50cfea23ff108aee2888125f5b9187af8a220/doc/languages-frameworks/python.section.md?plain=1#L726-L727)? But in this case, we *do* have unit tests, so my initial reaction is that it seems like there is not much value in this.
