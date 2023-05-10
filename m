From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snakemake should be moved to python-modules and built with buildPythonPackage
Date: Wed, 10 May 2023 17:23:34 +0000
Message-ID: <228356.c1542558291@nixpkgs.nixlore.dev>
In-Reply-To: <228356@nixpkgs.nixlore.dev>
References: <228356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228356#issuecomment-1542558291
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see - this reasoning makes sense to me, thanks.

> When first adding Snakemake to nixpkgs, we had a discussion like this. The understanding at the time was that Snakemake, same as [deluge](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/networking/p2p/deluge/default.nix) for example, is more an application incidentally written in Python than a Python library.
> 
> Because that, we have decided put it not as a Python module. The Snakemake [last version](https://snakemake.readthedocs.io/en/stable/index.html) not even has the Python API on his documentation.
> 
> About the `buildPythonPackage`, would exist any advantage of using it over `buildPythonApplication`? Maybe are you having the same bug as me? As reported on #230376?

This makes sense to me, thanks.

(I hadn't yet run into #230376 but rather #228362.)
