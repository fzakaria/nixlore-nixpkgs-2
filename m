From: "geluk" <geluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Thu, 24 Aug 2023 19:41:59 +0000
Message-ID: <247367.rc1304784977@nixpkgs.nixlore.dev>
In-Reply-To: <247367.rc1303287277@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.rc1303287277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1304784977
X-GitHub-Login: geluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expandvars/default.nix b/pkgs/development/python-modules/expandvars/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ag54IeVf8atE+MoItQ0rLQHAdqm8l52pQEZ8t/EFxWU=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +  ];

Done!
