From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.resolvelib: 0.5.5 -> 0.8.1
Date: Mon, 17 Jan 2022 20:08:34 +0000
Message-ID: <155380.rc786268511@nixpkgs.nixlore.dev>
In-Reply-To: <155380.rc786255738@nixpkgs.nixlore.dev>
References: <155380@nixpkgs.nixlore.dev> <155380.rc786255738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155380#discussion_r786268511
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8493,7 +8493,18 @@ in {
>  
>    resampy = callPackage ../development/python-modules/resampy { };
>  
> -  resolvelib = callPackage ../development/python-modules/resolvelib { };
> +  resolvelib-0_5 = callPackage ../development/python-modules/resolvelib {

Ansible is currently packaged as a library (`buildPythonPackage`), since it is consumed by 

- ansible-runner
- ansible-lint
- pytest-ansible

I'm sorry I don't have a good answer.
