From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Sat, 08 Jan 2022 17:24:27 +0000
Message-ID: <153896.rc780688206@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.2a1bea692f4a@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.2a1bea692f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780688206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minexr/default.nix b/pkgs/development/python-modules/minexr/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-EQSlcQJ8qwjRnCxslbT/BWkECRoh9lHm+w0UGdwW1ak=";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ numpy ];
> +

Missing pythonImportsCheck.
