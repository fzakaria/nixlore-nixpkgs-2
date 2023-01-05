From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] map-machine: init at unstable-2022-10-26
Date: Thu, 05 Jan 2023 13:34:41 +0000
Message-ID: <198459.rc1062479242@nixpkgs.nixlore.dev>
In-Reply-To: <198459.patch.faab4de1db01@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev> <198459.patch.faab4de1db01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459#discussion_r1062479242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/portolan/default.nix b/pkgs/development/python-modules/portolan/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, isPy3k
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "portolan";
> +  version = "1.0.1";
> +  disabled = !isPy3k;

that does not look that promising. 
```
        'License :: OSI Approved :: GNU General Public License v3 (GPLv3)',
        'Programming Language :: Python :: 2',
        'Programming Language :: Python :: 2.7',
        'Programming Language :: Python :: 3.3',
        'Programming Language :: Python :: 3.4',
        'Topic :: Scientific/Engineering :: Atmospheric Science',
        'Intended Audience :: Science/Research',
```

but since we are removing python2 support entirely we can drop this

```suggestion
```
