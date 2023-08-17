From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djangorestframework-stubs: init at 3.14.2
Date: Thu, 17 Aug 2023 12:05:41 +0000
Message-ID: <247913.rc1297124252@nixpkgs.nixlore.dev>
In-Reply-To: <247913.rc1292064460@nixpkgs.nixlore.dev>
References: <247913@nixpkgs.nixlore.dev> <247913.rc1292064460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247913#discussion_r1297124252
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-stubs/default.nix b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mypy
> +    requests
> +    types-pyyaml
> +    types-requests
> +    typing-extensions
> +  ];
> +
> +  doCheck = false;

Thanks, I've added the fetch from GitHub and added the test deps.
