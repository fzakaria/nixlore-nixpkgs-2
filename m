From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:12:50 +0000
Message-ID: <128986.rc664141223@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.47ebf4c490b1@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.47ebf4c490b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664141223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speaklater3/default.nix b/pkgs/development/python-modules/speaklater3/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "speaklater3";
> +  version = "1.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "ySYdS2taMEZyMS0esImb4Cj6yRdgGQqA/szTHTo7UEI=";
> +  };
> +

Missing pythonImportsCheck and checkPhase.
