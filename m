From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Wed, 28 Apr 2021 18:38:01 +0000
Message-ID: <121061.rc622442596@nixpkgs.nixlore.dev>
In-Reply-To: <121061@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r622442596
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0qagib2607qvp5fl71325qpyrpvfhgmk1zix0nbws91n6i3fzc6i";
> +    rev = "bfe1e691469011f0fd9c64856a47b07493556b4b"; # up-to-date 2021-04-28
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ setuptools boto3 awscli requests click pyyaml pydantic ];
> +
> +  # nimbo tests require an AWS instance
> +  doCheck = false;

Can we run `pythonImportsCheck`?
