From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Sat, 08 Jan 2022 17:23:59 +0000
Message-ID: <153896.rc780688146@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.12e1a3595cdb@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.12e1a3595cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780688146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yacs/default.nix b/pkgs/development/python-modules/yacs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "rbgirshick";
> +    repo = "yacs";
> +    rev = "v${version}";
> +    sha256 = "sha256-nO8FL4tTkfTthXYXxXORLieFwvn780DDxfrxC9EUUJ0=";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +

Missing checkPhase and pythonImportsCheck.
