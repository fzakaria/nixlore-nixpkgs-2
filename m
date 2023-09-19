From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 07:11:47 +0000
Message-ID: <249464.rc1329671524@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305968459@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305968459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329671524
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymeta3/default.nix b/pkgs/development/python-modules/pymeta3/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = properCaseName;
> +    hash = "sha256-GL2jJtmpu/WHv8DuC8loZJZNeLBnKIvPVdTZhoHQW8s=";
> +  };
> +
> +  doCheck = false; # Tests do not support Python3

:(

(marking this resolved just to clean up the PR. please reopen if there's something you'd like us to do here)
