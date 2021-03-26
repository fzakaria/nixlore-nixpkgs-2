From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakemake: 5.28.0 -> 6.0.5
Date: Fri, 26 Mar 2021 22:33:55 +0000
Message-ID: <117730.c808563484@nixpkgs.nixlore.dev>
In-Reply-To: <117730@nixpkgs.nixlore.dev>
References: <117730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117730#issuecomment-808563484
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**edit:** I apologize if there were pings, was copying from the plaintext and did not anticipate
```
[6.0.5] - 2021-03-11
====================
- Fix bug (introduced with 6.0) when handling of HTML directories in report (@johanneskoester).

[6.0.4] - 2021-03-11
====================
- Various textual improvements in the tutorial (@dlaehnemann).

[6.0.3] - 2021-03-08
====================
- No longer use a shortened hash for naming conda environments in .snakemake/conda (@johanneskoester).
- Various little updates to the docs (@johanneskoester).

[6.0.2] - 2021-03-03
====================
- Fix race condition in conda checking code (@johanneskoester).

[6.0.1] - 2021-03-03
====================
- Restored Python 3.5 compatibility by removing f-strings (@mbhall88)
- Fix rendering issue in the docs.
- Add gitpod dev environment and gitpod environment for the tutorial.

[6.0.0] - 2021-02-26
====================
- Introduced a new module system, see https://snakemake.readthedocs.io/en/stable/snakefiles/modularization.html#modules (@johanneskoester).
- Introduced a rule inheritance mechanism, see https://snakemake.readthedocs.io/en/stable/snakefiles/rules.html#rule-inheritance (@johanneskoester).
- Automatically containerize a conda-based pipeline with ``--containerize``, see https://snakemake.readthedocs.io/en/stable/snakefiles/deployment.html#containerization-of-conda-based-workflows (@johanneskoester).
- Use temporary files for long shell commands (@epruesse).
- Various fixes in the documentation (@ctb, @SilasK, @EthanHolleman).
- Fixed a bug in job grouping that led to non-deterministic behavior (@johanneskoester).


[5.32.2] - 2021-02-11
=====================
Changed
-------
- Fixed infinite loading of results in Snakemake reports (@FelixMoelder)


[5.32.1] - 2021-02-08
=====================
Changed
-------
- Improved warning on wildcard constraints (@jheuel)
- Improved logging from the new scheduler implementation (@johanneskoester)
- Restored Python 3.5 compatibility by removing f-strings (@mbhall88)
- Snakemake now automatically adds a global wildcard constraint for {scatteritem}, when scatter/gather support is used.
- The zip variant of Snakemake reports is now compressed (@FelixMoelder).
- Improved docs (@ctb).
- Make output file removal in cluster mode more robust (@sebschmi).


[5.32.0] - 2021-01-15
=====================
Changed
-------
- Handle accidental use of GLS backend with singularity (@vsoch).
- Improved and extended WMS-monitor implementation (@vsoch).
- Display index and total count in ``{scatteritem}`` when using the scatter-gather helper (@johanneskoester).
- Fixed problems with jobid display when handling checkpoint updates (@johanneskoester, @jmeppley).
- Fixed bug when checking for directory containment of output files (@jmeppley).
- Implement --no-subworkflows treatment in combination with --cluster (@goi42).

[5.31.1] - 2020-12-21
=====================
Changed
-------
- added wget again to the container image

[5.31.0] - 2020-12-21
=====================
Added
-----
- The ``Paramspace`` helper for automatically exploring parameter spaces given as Pandas dataframes.
- A new directive ``name:`` for setting rule names from variables.

Changed
-------
- Various small bug fixes for scheduling and checkpoint handling.
- Automatically block R_LIBS, PYTHONPATH, PERL5LIB, and PERLLIB when using conda with --use-conda. This behavior can be deactivated with --conda-not-block-envvars.
- Update container image to latest singularity.


[5.30.2] - 2020-12-16
=====================
Changed
-------
- Fix permission issues with jobscripts on some systems (@Phhere).
- Added notes on WSL to the tutorial (@RomainFeron).
- Scheduler fixes (@johanneskoester).
- Fixed a bug in checkpoint handling that led to hanging workflow execution (@jmeppley).
- Pass cluster nodes to subworkflows (@votti).
- Fix start time recording in metadata (@lparsons).
- Fix time retrieval in reports (@johanneskoester).
- Fix error when returning a Path from an input function (@sappjw).
- Extending monitoring docs with some notes about future api changes (@vsoch).



[5.30.0] - 2020-11-23
=====================
Added
-----
- Benchmarks now also report CPU time (@natir).

Changed
-------
- Fixed a reauthentication bug in Kubernetes support (@haizi-zh).

[5.29.0] - 2020-11-19
=====================
Changed
-------
- Fixed several bugs in reports and scheduler.
- Remove automatic (but buggy) encoding of csv/tsv files into HTML tables in the report (we will soon have a better alternative).
- Fixed bug in kubernetes executor occurring with large source files
```
