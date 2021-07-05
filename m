From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.citus: init at 10.0.3
Date: Mon, 05 Jul 2021 18:49:17 +0000
Message-ID: <129284.rc664089072@nixpkgs.nixlore.dev>
In-Reply-To: <129284.rc664053434@nixpkgs.nixlore.dev>
References: <129284@nixpkgs.nixlore.dev> <129284.rc664053434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129284#discussion_r664089072
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "10.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "citusdata";
> +    repo = "citus";
> +    rev = "v${version}";
> +    sha256 = "hzR4tQnws5kYyLY8xzoIiOEJrCQFj0t2d+lJg2c8/AE=";
> +    fetchSubmodules = false;

This is from `nix-prefetch-github owner repo --no-fetch-submodules --nix`, this is a bug there
