From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: additional Python packages in test driver
Date: Wed, 25 May 2022 17:27:42 +0000
Message-ID: <174441.rc881927458@nixpkgs.nixlore.dev>
In-Reply-To: <174441@nixpkgs.nixlore.dev>
References: <174441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174441#discussion_r881927458
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/additional-python-packages.nix b/nixos/tests/additional-python-packages.nix
> @@ -0,0 +1,13 @@
> +import ./make-test-python.nix ({ ... }:
> +{
> +  name = "additional-python-packages";
> +
> +  withAdditionalPythonPackages = p: [p.numpy];
> +
> +  nodes.machine = {...}: {};

Who needs VMs, right?

I guess `nodes = { };` didn't work?
