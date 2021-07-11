From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakemake: 6.5.0 -> 6.5.3
Date: Sun, 11 Jul 2021 14:41:47 +0000
Message-ID: <129943.c877811188@nixpkgs.nixlore.dev>
In-Reply-To: <129943@nixpkgs.nixlore.dev>
References: <129943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129943#issuecomment-877811188
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[6.5.3] - 2021-07-06
====================
- Fixed a bug occuring when using --resources in the command line interface (johanneskoester).
- Minor improvements in the docs (johanneskoester).

[6.5.2] - 2021-07-02
====================
- Create directory pointed to by tmpdir resource if it does not yet exist (johanneskoester).
- Use a single core again in dryrun if --cores is not specified (johanneskoester).
- Bugfix for FTP remote provider (jmeppley).
- Improved documentation (corneliusroemer).


[6.5.1] - 2021-06-24
====================
- Extended best practices document (johanneskoester)
- Restore ``-j all`` behavior for local execution as a (deprecated) way of running Snakemake on all cores. Recommended now: ``--cores all`` (johanneskoester).
- Improved handling and better error messages for checkpoints (johanneskoester).
