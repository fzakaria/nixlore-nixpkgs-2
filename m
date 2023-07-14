From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 12:20:17 +0000
Message-ID: <243459.rc1263671417@nixpkgs.nixlore.dev>
In-Reply-To: <243459.rc1263665819@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.rc1263665819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1263671417
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +          hash = "sha256-1E2VUbvte/qIZ1Mk+E77mqhXOE1E6fsh61MPCgutuBU=";
> +        };
> +        doCheck = false;
> +      });
> +    };
> +  };
> +in
> +with py.pkgs;

That are just the python-packages, not the global `pkgs`.
