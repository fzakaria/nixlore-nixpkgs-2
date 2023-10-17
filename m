From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Tue, 17 Oct 2023 11:08:02 +0000
Message-ID: <243288.rc1361932581@nixpkgs.nixlore.dev>
In-Reply-To: <243288.patch.46f48e86a8b7@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.patch.46f48e86a8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1361932581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar/default.nix b/pkgs/development/python-modules/pulsar/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    certifi
> +  ];
> +
> +  # Requires to setup a cluster
> +  doCheck = false;

We should add a pythonImportsCheck
