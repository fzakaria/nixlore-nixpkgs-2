From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.calver: init at 2022.6.26
Date: Sat, 10 Dec 2022 07:23:42 +0000
Message-ID: <205402.rc1045009585@nixpkgs.nixlore.dev>
In-Reply-To: <205402.patch.9928825c026e@nixpkgs.nixlore.dev>
References: <205402@nixpkgs.nixlore.dev> <205402.patch.9928825c026e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205402#discussion_r1045009585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/calver/default.nix b/pkgs/development/python-modules/calver/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-4FSTo7F1F+8XSPvmENoR8QSF+qfEFrnTP9SlLXSJT4s=";
> +  };
> +
> +  meta = {
> +    description = "Setuptools extension for CalVer package versions";
> +    homepage = "https://github.com/di/calver";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

Why empty?
