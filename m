From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-autoapi: init at version 1.5.1
Date: Thu, 15 Oct 2020 08:50:31 +0000
Message-ID: <98202.rc505362007@nixpkgs.nixlore.dev>
In-Reply-To: <98202.rc491078153@nixpkgs.nixlore.dev>
References: <98202@nixpkgs.nixlore.dev> <98202.rc491078153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98202#discussion_r505362007
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1hq96s0kg5v6zkb813k4w11rx0n1hv9iqyllsj24sa0qfsgbdzwm";
> +  };
> +
> +  propagatedBuildInputs = [ astroid jinja2 pyyaml sphinx unidecode ];
> +

Thx @jonringer, I've added the tests.
