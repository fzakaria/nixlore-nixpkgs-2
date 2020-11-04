From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 06:38:26 +0000
Message-ID: <102675.rc517123947@nixpkgs.nixlore.dev>
In-Reply-To: <102675.rc517110536@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.rc517110536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517123947
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "02rccpjnfxafp7csh49niba239yggp18cgjd2n9agalg71vfhlsh";
> +  };
> +
> +  nativeBuildInputs = [ dos2unix findutils ];
> +  propagatedBuildInputs = [ cpyparsing pygments prompt_toolkit ipykernel mypy watchdog ];
> +

Tests added but not all are passing; looking into it and leaving this review comment open for now.
