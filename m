From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.certbot-dns-inwx: init at 2.1.3
Date: Sat, 10 Sep 2022 18:29:25 +0000
Message-ID: <190677.rc967687591@nixpkgs.nixlore.dev>
In-Reply-To: <190677.patch.4a14bde4e4a7@nixpkgs.nixlore.dev>
References: <190677@nixpkgs.nixlore.dev> <190677.patch.4a14bde4e4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190677#discussion_r967687591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot-dns-inwx/default.nix b/pkgs/development/python-modules/certbot-dns-inwx/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    acme
> +    certbot
> +  ];
> +
> +  # Doesn't have any tests
> +  doCheck = false;

Can we add a pythonImportsCheck?
