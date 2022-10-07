From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Fri, 07 Oct 2022 22:53:52 +0000
Message-ID: <194954.rc990540432@nixpkgs.nixlore.dev>
In-Reply-To: <194954.patch.198f5229652d@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev> <194954.patch.198f5229652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#discussion_r990540432
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ed25519-blake2b/default.nix b/pkgs/development/python-modules/ed25519-blake2b/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "ed25519-blake2b";
> +  version = "1.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-0aHLkDLsMHzpW0HGGUQP1NP87MGPIkA1zH1tx6fY70A=";
> +  };
> +

Suggest adding a `pythonImportsCheck`
