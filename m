From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Tue, 18 Jul 2023 00:51:11 +0000
Message-ID: <243010.rc1266052326@nixpkgs.nixlore.dev>
In-Reply-To: <243010.patch.c461142d7424@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.patch.c461142d7424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1266052326
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwcli/default.nix b/pkgs/development/python-modules/mwcli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    docopt
> +    para
> +  ];
> +
> +  # Tests require mwxml
> +  doCheck = false;

why can't these test be run? mxml is packaged in this PR
