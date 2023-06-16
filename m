From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.genson: init at 1.2.2
Date: Fri, 16 Jun 2023 14:47:58 +0000
Message-ID: <237775.rc1232353172@nixpkgs.nixlore.dev>
In-Reply-To: <237775.rc1229909048@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev> <237775.rc1229909048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775#discussion_r1232353172
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-3RaGY/F//Zt3aOH5ZO+jvRc6vn0+yT14MTYg6yCzO3w=";
> +  };
> +
> +  patches = [ ./fix-test-bin.patch ];
> +
> +  propagatedBuildInputs = [ jsonschema ];
> +

Done
