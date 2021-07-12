From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] md-tangle: init at 1.9.1
Date: Mon, 12 Jul 2021 01:45:30 +0000
Message-ID: <129785.rc667574936@nixpkgs.nixlore.dev>
In-Reply-To: <129785.patch.68ab64ca7769@nixpkgs.nixlore.dev>
References: <129785@nixpkgs.nixlore.dev> <129785.patch.68ab64ca7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129785#discussion_r667574936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/md-tangle/default.nix b/pkgs/development/tools/md-tangle/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1xsqbq7kbgq5r050b07ixfn5v0w61a8nwd9d0vbbyjqgc8i6m6c6";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +  ];
> +

checkInputs and pythonImportsCheck?
