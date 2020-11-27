From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Fri, 27 Nov 2020 03:02:33 +0000
Message-ID: <105078.rc531359502@nixpkgs.nixlore.dev>
In-Reply-To: <105078.patch.6c86b393aec3@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev> <105078.patch.6c86b393aec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#discussion_r531359502
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-air-control/default.nix b/pkgs/development/python-modules/py-air-control/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0g9qkaygjyyxkhgx51m8hhj9inlzmynzw6l4vp7g1cflrn8g3i92";
> +  };
> +
> +  propagatedBuildInputs = [ pycryptodomex coapthon3 ];
> +
> +  # Disabling tests because they are not included in the package.
> +  doCheck = false;

Ditto here (please add a `pythonImportsCheck`)
