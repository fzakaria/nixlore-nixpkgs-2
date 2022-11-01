From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Tue, 01 Nov 2022 10:06:34 +0000
Message-ID: <198093.rc1010274906@nixpkgs.nixlore.dev>
In-Reply-To: <198093.rc1010172689@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.rc1010172689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1010274906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,103 @@
> [...]
> +, perl
> +, gsl
> +, xcbuild
> +, python3
> +, usempi ? false
> +, useiv ? true
> +, core ? false
> +, rx3d ? false

This must be done because rx3d could be a package and then things would break.
