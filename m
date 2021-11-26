From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 12:18:17 +0000
Message-ID: <147036.rc757456234@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.e54be9a1383a@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.e54be9a1383a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757456234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    pygments
> +    requests
> +    result
> +    setuptools
> +    tenacity
> +    widlparser
> +  ];
> +

Package has tests we can run and a pythonImportsCheck can also be added.
