From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.qiling: init at 1.2.3
Date: Wed, 21 Apr 2021 00:25:12 +0000
Message-ID: <120006.rc617119963@nixpkgs.nixlore.dev>
In-Reply-To: <120006.patch.e2065958f93c@nixpkgs.nixlore.dev>
References: <120006@nixpkgs.nixlore.dev> <120006.patch.e2065958f93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120006#discussion_r617119963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pyelftools
> +    gevent
> +  ];
> +
> +  # Tests are broken (attempt to import a file that tells you not to import it,
> +  # amongst other things)
> +  doCheck = false;
> +

Missing pythonImportsCheck.
