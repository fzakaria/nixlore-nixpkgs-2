From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: 0.6.11 -> 0.6.12
Date: Sun, 27 Jun 2021 15:41:51 +0000
Message-ID: <128265.rc659339915@nixpkgs.nixlore.dev>
In-Reply-To: <128265.patch.fb81b076729e@nixpkgs.nixlore.dev>
References: <128265@nixpkgs.nixlore.dev> <128265.patch.fb81b076729e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128265#discussion_r659339915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdf3/default.nix b/pkgs/development/python-modules/pypdf3/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-DGKpR4p3z8tw4gKi5Hmj09svysD3Hkn4NklhgROmEAU=";
> +  };
> +
> +  LC_ALL = "en_US.UTF-8";
> +  buildInputs = [ glibcLocales ];
> +
> +  checkPhase = ''
> +    ${python3.interpreter} -m unittest tests/*.py

```suggestion
    ${python.interpreter} -m unittest tests/*.py
```
