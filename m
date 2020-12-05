From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hjson: fix wrapper
Date: Sat, 05 Dec 2020 13:01:26 +0000
Message-ID: <105398.c739248184@nixpkgs.nixlore.dev>
In-Reply-To: <105398@nixpkgs.nixlore.dev>
References: <105398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105398#issuecomment-739248184
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
...
running test
............................................................................................................
----------------------------------------------------------------------
Ran 108 tests in 2.500s

OK
Finished executing setuptoolsCheckPhase
/nix/store/i5vczg3za00s2015zgj0w5y95hzampni-python3.8-hjson-3.0
```
Looks much better now!
```console
$ /nix/store/i5vczg3za00s2015zgj0w5y95hzampni-python3.8-hjson-3.0.2/bin/hjson --help
Hjson, a user interface for JSON

Usage:
  hjson [options]
  hjson [options] <input>
  hjson (-h | --help)
  hjson (-V | --version)

Options:
  -h --help     Show this screen.
  -j            Output as formatted JSON.
  -c            Output as JSON.
  -V --version  Show version.

```
