From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.meshcat: init at 0.3.2
Date: Tue, 03 Jan 2023 22:14:00 +0000
Message-ID: <206315.rc1060997696@nixpkgs.nixlore.dev>
In-Reply-To: <206315.patch.06dce76d214d@nixpkgs.nixlore.dev>
References: <206315@nixpkgs.nixlore.dev> <206315.patch.06dce76d214d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206315#discussion_r1060997696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyngrok/default.nix b/pkgs/development/python-modules/pyngrok/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-dws4Z4LzgkkOGTS5LZn/MU8ZKr70n4PWocezsDhxeT4=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pyyaml
> +  ];
> +

checkPhase and pythonImportsCheck are missing.
