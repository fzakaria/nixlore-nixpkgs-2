From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audible-cli: Init at 0.1.3
Date: Sat, 14 May 2022 13:55:25 +0000
Message-ID: <168124.rc872982749@nixpkgs.nixlore.dev>
In-Reply-To: <168124.rc869763804@nixpkgs.nixlore.dev>
References: <168124@nixpkgs.nixlore.dev> <168124.rc869763804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168124#discussion_r872982749
X-GitHub-Login: jvanbruegge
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

Added that now
