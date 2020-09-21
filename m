From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clifford: fix tests
Date: Mon, 21 Sep 2020 18:03:19 +0000
Message-ID: <98404.r492857634@nixpkgs.nixlore.dev>
In-Reply-To: <98404@nixpkgs.nixlore.dev>
References: <98404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98404#pullrequestreview-492857634
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why, but it fails:
```
  clifford/test/test_cga.py .......x.......xx....x/nix/store/gnylh7dnvw9rcaz4y64f89z6x69rkcz2-pytest-check-hook/nix-support/setup-hook: line 40:    62 Aborted                 (core dumped) /nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/bin/python3.8 -m pytest -k "not test_iterative_model_match and not test_estimate_rotor and not test_estimate_motor and not test_array_control and not test_clustering and not test_write_and_read and not test_assign_objects_to_objects and not test_general_logarithm_conformal and not test_get_properties_of_sphere and not test_get_midpoint_between_lines" --pyargs clifford --benchmark-skip -m 'not veryslow'
cannot build derivation '/nix/store/gcfmri4ic7g7bsks63wbnzjhm3ca109z-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/gcfmri4ic7g7bsks63wbnzjhm3ca109z-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/98404
1 package failed to build:
python38Packages.clifford

1 package built:
python37Packages.clifford
```
