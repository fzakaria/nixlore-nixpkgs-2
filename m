From: "tljuniper" <tljuniper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: additional Python packages in test driver
Date: Sun, 29 May 2022 09:26:36 +0000
Message-ID: <174441.rc884240201@nixpkgs.nixlore.dev>
In-Reply-To: <174441.rc881927458@nixpkgs.nixlore.dev>
References: <174441@nixpkgs.nixlore.dev> <174441.rc881927458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174441#discussion_r884240201
X-GitHub-Login: tljuniper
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

No VMs --> probably the fastest nixos test yet! :grin: 

TBH, I didn't try that. It does work---I've fixed it here and in the docs.
