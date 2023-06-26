From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlboiler-crbd: init at unstable-2022-06-12
Date: Mon, 26 Jun 2023 15:28:05 +0000
Message-ID: <198261.rc1242376823@nixpkgs.nixlore.dev>
In-Reply-To: <198261.patch.887828e3ca3c@nixpkgs.nixlore.dev>
References: <198261@nixpkgs.nixlore.dev> <198261.patch.887828e3ca3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198261#discussion_r1242376823
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlboiler-crdb/default.nix b/pkgs/development/tools/database/sqlboiler-crdb/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "sqlboiler-crdb";
> +    rev = "${version}";
> +    sha256 = "sha256-RlppCRYP7TlM1z1PiXtEVifNVxQHwLuoBXxgYIpUirE=";
> +  };
> +
> +  vendorSha256 = "sha256-N16GH8ZDyeWWBsaaG4RkJwzAbuQ7E8YjZAgVsfeECo4";
> +
> +  checkPhase = [ ]; # requires a running testdb

If so, then you can simply `doCheck = false;`.
