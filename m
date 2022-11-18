From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xpaste: init at 1.5
Date: Fri, 18 Nov 2022 01:14:56 +0000
Message-ID: <201602.rc1025895491@nixpkgs.nixlore.dev>
In-Reply-To: <201602.patch.d7251c9d296d@nixpkgs.nixlore.dev>
References: <201602@nixpkgs.nixlore.dev> <201602.patch.d7251c9d296d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201602#discussion_r1025895491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xpaste/default.nix b/pkgs/tools/text/xpaste/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    xlib
> +  ];
> +
> +  # no tests
> +  doCheck = false;

Can we do an pythonImportsCheck instead?
