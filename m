From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niwidgets: init at 0.2.2
Date: Wed, 13 Apr 2022 14:14:38 +0000
Message-ID: <168423.rc849535007@nixpkgs.nixlore.dev>
In-Reply-To: <168423.rc849076946@nixpkgs.nixlore.dev>
References: <168423@nixpkgs.nixlore.dev> <168423.rc849076946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168423#discussion_r849535007
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipyvolume/default.nix b/pkgs/development/python-modules/ipyvolume/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "Gcve6i2InNG7cPe4L4FIM60LPRFcgXHXt4YIUdj7vSY=";
> +  };
> +  propagatedBuildInputs = [ ipywidgets pythreejs ipywebrtc pillow ];
> +  doCheck = false; # tries to do some headless browsing
> +  pythonImportsCheck = [ "ipyvolume" ];
> +  meta = {

I'm tempted to leave as is otherwise I would want to change this across all the default.nix(es) for consistency.
