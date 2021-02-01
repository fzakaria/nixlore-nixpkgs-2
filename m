From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.nose2: 0.9.2 -> 0.10.0
Date: Mon, 01 Feb 2021 17:16:50 +0000
Message-ID: <111406.r580582924@nixpkgs.nixlore.dev>
In-Reply-To: <111406@nixpkgs.nixlore.dev>
References: <111406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111406#pullrequestreview-580582924
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111406#issuecomment-771013683)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111406]$ ./results/python38Packages.nose2/bin/nose2 -h
usage: nose2 [-s START_DIR] [-t TOP_LEVEL_DIRECTORY] [--config [CONFIG]] [--no-user-config] [--no-plugins] [--plugin PLUGINS] [--exclude-plugin EXCLUDE_PLUGINS] [--verbosity VERBOSITY] [--verbose] [--quiet]
             [--log-level LOG_LEVEL] [-B] [--coverage PATH] [--coverage-report TYPE] [--coverage-config FILE] [-C] [-D] [-F] [--log-capture] [--pretty-assert] [-h]
             [testNames [testNames ...]]

positional arguments:
  testNames
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
