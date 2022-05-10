From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audible-cli: Init at 0.1.3
Date: Tue, 10 May 2022 23:57:47 +0000
Message-ID: <168124.rc869763804@nixpkgs.nixlore.dev>
In-Reply-To: <168124.patch.41ce59ddb9f8@nixpkgs.nixlore.dev>
References: <168124@nixpkgs.nixlore.dev> <168124.patch.41ce59ddb9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168124#discussion_r869763804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audible/default.nix b/pkgs/development/python-modules/audible/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [ beautifulsoup4 httpx pbkdf2 pillow pyaes rsa ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'httpx>=0.20.*,<=0.22.*' 'httpx'
> +  '';
> +

```suggestion

  pythonImportsCheck = [ "audible" ];

```
