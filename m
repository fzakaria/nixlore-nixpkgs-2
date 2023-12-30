From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sat, 30 Dec 2023 12:15:49 +0000
Message-ID: <203093.rc1438578681@nixpkgs.nixlore.dev>
In-Reply-To: <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1438578681
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "JelteF";
> +    repo = "PyLaTeX";
> +    rev = "v${version}";
> +    hash = "sha256-gZKMYGMp7bzDY5+Xx9h1AFP4l0Zd936fDfSXyW5lY1k=";
> +  };
> +

```suggestion

  nativeBuildInputs = [
    setuptools
  ];

```
