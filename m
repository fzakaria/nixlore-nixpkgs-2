From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.me-cleaner: move to python-modules
Date: Fri, 12 Nov 2021 16:27:12 +0000
Message-ID: <138176.rc748422040@nixpkgs.nixlore.dev>
In-Reply-To: <138176.patch.27d94c8c9867@nixpkgs.nixlore.dev>
References: <138176@nixpkgs.nixlore.dev> <138176.patch.27d94c8c9867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138176#discussion_r748422040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/me-cleaner/default.nix b/pkgs/development/python-modules/me-cleaner/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    installManPage man/me_cleaner.1
> +  '';

Missing checkPhase and pythonImportsCheck.
