From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djangorestframework-stubs: init at 3.14.2
Date: Mon, 14 Aug 2023 04:59:26 +0000
Message-ID: <247913.rc1292974134@nixpkgs.nixlore.dev>
In-Reply-To: <247913.rc1292064460@nixpkgs.nixlore.dev>
References: <247913@nixpkgs.nixlore.dev> <247913.rc1292064460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247913#discussion_r1292974134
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

Thanks, yes that's not needed. Fixed!
