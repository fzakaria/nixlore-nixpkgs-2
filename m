From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Sat, 19 Aug 2023 13:52:43 +0000
Message-ID: <241313.rc1299189071@nixpkgs.nixlore.dev>
In-Reply-To: <241313.rc1298655398@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev> <241313.rc1298655398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#discussion_r1299189071
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule/plugins.nix b/pkgs/development/python-modules/molecule/plugins.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "molecule"
> +  ];
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +    setuptools-scm
> +  ];
> +

https://github.com/NixOS/nixpkgs/pull/241313/commits/1d37534b1c1ac6259ee189a6c3971763765a1fc4, hope it's fine :smile:.
