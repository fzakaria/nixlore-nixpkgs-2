From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kb: init at 0.1.7
Date: Mon, 27 Feb 2023 01:11:41 +0000
Message-ID: <218509.rc1118192968@nixpkgs.nixlore.dev>
In-Reply-To: <218509.rc1118187150@nixpkgs.nixlore.dev>
References: <218509@nixpkgs.nixlore.dev> <218509.rc1118187150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218509#discussion_r1118192968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kb/default.nix b/pkgs/tools/misc/kb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    attrs
> +    gitpython
> +  ];
> +
> +  nativeCheckInputs = [ python3Packages.pytest ];
> +
> +  doCheck = true;
> +

Yep, `doCheck` defaults to true inside `buildPythonPackage`.
