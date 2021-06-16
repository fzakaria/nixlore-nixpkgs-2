From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Wed, 16 Jun 2021 16:42:18 +0000
Message-ID: <127000.rc652864600@nixpkgs.nixlore.dev>
In-Reply-To: <127000.patch.f05fba8db032@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.patch.f05fba8db032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r652864600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simber/default.nix b/pkgs/development/python-modules/simber/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deepjyoti30";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0ksc2m61j5ijj0sq6kkc0hhkmfy9f51h9z3cl2sf8g6wbr9vc47h";
> +  };
> +
> +  propagatedBuildInputs = [ colorama ];

checkInputs and pythonImportsChecks?
