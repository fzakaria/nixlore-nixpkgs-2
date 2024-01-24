From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: Add pyocclient and dash bootstrap components
Date: Wed, 24 Jan 2024 14:33:58 +0000
Message-ID: <177038.rc1465004534@nixpkgs.nixlore.dev>
In-Reply-To: <177038.rc1260287055@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev> <177038.rc1260287055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038#discussion_r1465004534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    dash
> +  ];
> +
> +  # Strange test failure:
> +  # TypeError: calling <class 'dash_bootstrap_components._components.CardImg.CardImg'> returned CardImg(None), not a test
> +  doCheck = false;

I think this is one of the last left open things
