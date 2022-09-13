From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.sphinxcontrib-sphinxemoji: init at 0.2.0
Date: Tue, 13 Sep 2022 07:27:55 +0000
Message-ID: <145443.rc969247774@nixpkgs.nixlore.dev>
In-Reply-To: <145443.patch.e542abb0ee6f@nixpkgs.nixlore.dev>
References: <145443@nixpkgs.nixlore.dev> <145443.patch.e542abb0ee6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145443#discussion_r969247774
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxemoji/default.nix b/pkgs/development/python-modules/sphinxemoji/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sphinx-contrib";
> +    repo = "emojicodes"; # does not match pypi name
> +    rev = "v${version}";
> +    sha256 = "sha256-TLhjpJpUIoDAe3RZ/7sjTgdW+5s7OpMEd1/w0NyCQ3A=";
> +  };
> +  pythonImportsCheck = [ "sphinxemoji" ];

```suggestion
  pythonImportsCheck = [ "sphinxemoji" ];
```
I'm more familiar with putting this line after `postInstall`
