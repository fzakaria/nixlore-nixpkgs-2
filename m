From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.withings-api: init at 2.4.0
Date: Sun, 16 Oct 2022 19:54:56 +0000
Message-ID: <196312.rc996487182@nixpkgs.nixlore.dev>
In-Reply-To: <196312.patch.d40e8fe85ca1@nixpkgs.nixlore.dev>
References: <196312@nixpkgs.nixlore.dev> <196312.patch.d40e8fe85ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196312#discussion_r996487182
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/withings-api/default.nix b/pkgs/development/python-modules/withings-api/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pname = "withings_api";
> +    inherit version;
> +    sha256 = "sha256-vQ6MKeD4g4QTkXx638FW53mTkx78af7NQXF00kxgM10=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'requests-oauth = ">=0.4.1"' '''

Can we also report this issue upstream?
