From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Tue, 29 Mar 2022 09:12:37 +0000
Message-ID: <165871.rc837244577@nixpkgs.nixlore.dev>
In-Reply-To: <165871.rc835915994@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.rc835915994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r837244577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonconversion/default.nix b/pkgs/development/python-modules/jsonconversion/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.2.13";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-4hMY0N/Px+g5zn3YzNfDWPyi8Pglvd/c2N9SeC4JoZ0=";
> +  };
> +
> +  checkInputs = [ pytest-runner pytest numpy ];

Then please patch it out. pytest-runner does not work in the nix sandbox anyway.
