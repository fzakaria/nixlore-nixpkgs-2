From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Thu, 18 Nov 2021 17:27:44 +0000
Message-ID: <146430.rc752468393@nixpkgs.nixlore.dev>
In-Reply-To: <146430.patch.cbfec29e810d@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.patch.cbfec29e810d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r752468393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moz-phab/default.nix b/pkgs/applications/misc/moz-phab/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    distro
> +    glean-sdk
> +    python-hglib
> +    sentry-sdk
> +    setuptools
> +  ];
> +  buildInputs = [
> +    pkgs.mercurial

```suggestion
    mercurial
```
