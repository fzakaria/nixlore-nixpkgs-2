From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.signify: init at 0.3.0
Date: Tue, 23 Feb 2021 08:28:54 +0000
Message-ID: <114054.rc580845587@nixpkgs.nixlore.dev>
In-Reply-To: <114054.patch.9033b0a9316f@nixpkgs.nixlore.dev>
References: <114054@nixpkgs.nixlore.dev> <114054.patch.9033b0a9316f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114054#discussion_r580845587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certvalidator/default.nix b/pkgs/development/python-modules/certvalidator/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ki0UHJQ5OrKFyjQzjhjdQJPjrjMLHyeOlsg3y2LP+q0=";
> +  };
> +
> +  propagatedBuildInputs = [ asn1crypto oscrypto ];
> +
> +  doCheck = false;

Please add a pythonImportsCheck and a comment why tests are disabled.
