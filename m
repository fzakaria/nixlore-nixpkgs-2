From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monty: use pytestCheckHook
Date: Sat, 08 May 2021 08:00:40 +0000
Message-ID: <122161.r654970725@nixpkgs.nixlore.dev>
In-Reply-To: <122161@nixpkgs.nixlore.dev>
References: <122161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122161#pullrequestreview-654970725
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/122161

5 packages marked as broken and skipped:
python38Packages.dftfit python38Packages.lammps-cython python38Packages.pymatgen-lammps python39Packages.lammps-cython python39Packages.pymatgen-lammps

2 packages failed to build:
python38Packages.sumo python39Packages.sumo

4 packages built:
python38Packages.monty python38Packages.pymatgen python39Packages.monty python39Packages.pymatgen
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
