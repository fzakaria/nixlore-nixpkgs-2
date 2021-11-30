From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.openai: init at 0.11.4
Date: Tue, 30 Nov 2021 20:03:01 +0000
Message-ID: <147185.rc759618693@nixpkgs.nixlore.dev>
In-Reply-To: <147185.patch.ee3c45f0e46d@nixpkgs.nixlore.dev>
References: <147185@nixpkgs.nixlore.dev> <147185.patch.ee3c45f0e46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147185#discussion_r759618693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "9f16206e48ce7aaf499703a07e9196e40a62e3364149105fbe1f9a2f82efecf3";
> +  };
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];
> +

Please add a checkPhase or pythonImportsCheck.
