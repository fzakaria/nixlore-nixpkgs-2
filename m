From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jupyterlab: 2.2.9 -> 3.0.11
Date: Wed, 17 Mar 2021 17:47:21 +0000
Message-ID: <107869.rc596252416@nixpkgs.nixlore.dev>
In-Reply-To: <107869.rc562186111@nixpkgs.nixlore.dev>
References: <107869@nixpkgs.nixlore.dev> <107869.rc562186111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107869#discussion_r596252416
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "01992bz0j36ibb859fshznbk7njxy7dab0krvdra8asr32brbki3";
> +  };
> +
> +  postPatch = ''

Done, thanks!
