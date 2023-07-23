From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dbt: init at 1.5.3
Date: Sun, 23 Jul 2023 16:24:28 +0000
Message-ID: <243415.rc1271476539@nixpkgs.nixlore.dev>
In-Reply-To: <243415.patch.0b8b643e8561@nixpkgs.nixlore.dev>
References: <243415@nixpkgs.nixlore.dev> <243415.patch.0b8b643e8561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243415#discussion_r1271476539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix b/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-rKv3Vy2w5/XL9pg9SV7vVAgfcb45IzDrOq25zLOdqqQ=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    six
> +  ];
> +

Do we have tests to run?
