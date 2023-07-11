From: "bigluck" <bigluck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: poetry-core-1.6.1 required by poetry-1.5.1 on x86_64-darwin
Date: Tue, 11 Jul 2023 13:56:33 +0000
Message-ID: <242846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242846
X-GitHub-Login: bigluck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

```bash
$ nix-env --query --available poetry
poetry-1.5.1

$ nix-env --install poetry
```

### Build log

```
installing 'poetry-1.5.1'
these 37 derivations will be built:
  /nix/store/mqrsr3ikq3m3dl362vg626d57zava4py-python3.10-poetry-core-1.6.1.drv
  /nix/store/dq1ilf6cvmrnhv7bkahn1zh7hrhm0ax0-python3.10-pkgconfig-1.5.5.drv
  /nix/store/3zv97n75icbl1mc4vzzfvgkq1zggglyl-python3.10-faust-cchardet-2.1.18.drv
  /nix/store/0pfxc7szsa273w8gfm2a9nz7y7xdqqp8-python3.10-clevercsv-0.8.0.drv
  /nix/store/nbqc6wh0g8cnxy9cn4lq3drykahc1s95-python3.10-iso8601-1.1.0.drv
  /nix/store/jv8lkib27mhyz5vbx39fikbabnwvbwrz-python3.10-cryptography-40.0.1.drv
  /nix/store/ilphx84qdsbnxcjk9954fhaprn119n0x-python3.10-service-identity-21.1.0.drv
  /nix/store/rmxwqmih0x433rlf1nplhvbxmvgvf8aa-python3.10-pyopenssl-23.1.1.drv
  /nix/store/hwpyzj8n9kygswlnw6kivb4dix6lnh8p-python3.10-twisted-22.10.0.drv
  /nix/store/0y2j9q5586sx6gdj1jdppr13a4apjy0d-python3.10-jsonschema-4.17.3.drv
  /nix/store/m7hvg05hk26v8cm33hndnjblw3san6dm-python3.10-pytest-httpserver-1.0.6.drv
  /nix/store/713m0xsn8sq408jbk3r5q2mpw06jiyif-python3.10-responses-0.23.1.drv
  /nix/store/sz11nk1y4gk2230mm94x2733diy6hn27-python3.10-flit-3.8.0.drv
  /nix/store/hsrqxskc62m8n3klc9ygwc16n15x78hp-flit-build-hook.drv
  /nix/store/i7y7vpmzkqi8bn0kb0pyl688xbij89sp-python3.10-more-itertools-9.1.0.drv
  /nix/store/s4bd14g5c9fx4cgnnwl0c5s2wc694414-python3.10-jaraco.functools-3.6.0.drv
  /nix/store/7rxm0l86cfk9nwpxpdwdxgwy9xxdirx8-python3.10-tempora-5.2.1.drv
  /nix/store/55cgfh1cg5f0jfkcq682b2xablgagl4m-python3.10-portend-3.1.0.drv
  /nix/store/7cph75mlm6wgi4y9pyp797sf94gdzc14-python3.10-dnspython-2.3.0.drv
  /nix/store/a8v3gwypa0c4yp70irs3j93gi0fjppar-python3.10-email-validator-1.3.1.drv
  /nix/store/w3j86zadd2ijc1pw0ld27lkagpa9f1an-python3.10-sh-2.0.2.drv
  /nix/store/b1bzx6f53d8bz9cpbyicf00fbxivdvz7-python3.10-python-dotenv-1.0.0.drv
  /nix/store/yn4s5b0lp2b731av935i12yvysdx33kv-python3.10-pydantic-1.10.9.drv
  /nix/store/6a09yccyqrmwaix793m2q08rh7gj1qab-python3.10-inflect-6.0.4.drv
  /nix/store/ccc4nmmqjna082m0z27z53w6pj7h1vkh-python3.10-jaraco.classes-3.1.1.drv
  /nix/store/i1cqf2xla94ns985q4h0986llxj6835m-python3.10-jaraco.text-3.11.1.drv
  /nix/store/6cw6x0hndr8ypy3xwsf0j7z2m0hbsq5v-python3.10-jaraco.collections-4.3.0.drv
  /nix/store/xf4bww2aq3m382n1sccj7y2jkvk452y4-python3.10-scikit-build-0.16.7.drv
  /nix/store/v85wibqw8ylp5asxjqc4bkgb6h1y1gva-python3.10-rapidfuzz-3.0.0.drv
  /nix/store/ax9pbkqh3lnd7h7hzkl4zd1kjjwj9kfs-python3.10-cleo-2.0.1.drv
  /nix/store/b1r73m5nyhajl47v8lp7wbry4ys9234g-python3.10-deepdiff-6.3.0.drv
  /nix/store/9wyjhi4bdxngsnxz27rj1kj6rxm8xblw-python3.10-cheroot-9.0.0.drv
  /nix/store/nn357gadzmlrsbg4g79v27k5qnd054ii-python3.10-cherrypy-18.8.0.drv
  /nix/store/bs6ayjc6siw0phl84dp5vyxp0y5x27fa-python3.10-cachecontrol-0.12.14.drv
  /nix/store/cms8i8wpbjxj86kw7hr0zrjd56rgfyjn-python3.10-poetry-plugin-export-1.4.0.drv
  /nix/store/x4py6v40vs8a8z62pbiz6pd98ycdnpv7-python3.10-keyring-23.13.1.drv
  /nix/store/9j21d4dpm2vnsgh0lchbf0nb1ll0a56a-python3.10-poetry-1.5.1.drv
building '/nix/store/mqrsr3ikq3m3dl362vg626d57zava4py-python3.10-poetry-core-1.6.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
unpacking sources
unpacking source archive /nix/store/cs7hp4x30rb2fn6rc2hkhgh8n7v1vlfv-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/vendors/pyproject.toml
patching sources
applying patch /nix/store/3i50pvfnhbvy842dlj78k7cj9fklxs5m-80d7dcdc722dee0e09e5f3303b663003d794832c.patch
patching file src/poetry/core/_vendor/_pyrsistent_version.py
patching file src/poetry/core/_vendor/attr/__init__.py
Hunk #1 FAILED at 1.
Hunk #2 FAILED at 20.
Hunk #3 succeeded at 30 (offset -22 lines).
Hunk #4 succeeded at 43 (offset -22 lines).
Hunk #5 FAILED at 81.
3 out of 5 hunks FAILED -- saving rejects to file src/poetry/core/_vendor/attr/__init__.py.rej
patching file src/poetry/core/_vendor/attr/_cmp.py
patching file src/poetry/core/_vendor/attr/_compat.py
Hunk #1 FAILED at 12.
1 out of 1 hunk FAILED -- saving rejects to file src/poetry/core/_vendor/attr/_compat.py.rej
patching file src/poetry/core/_vendor/attr/_funcs.py
Hunk #1 succeeded at 345 (offset 14 lines).
Hunk #2 succeeded at 408 (offset 47 lines).
patching file src/poetry/core/_vendor/attr/_make.py
Hunk #2 FAILED at 11.
Hunk #3 succeeded at 28 (offset 5 lines).
Hunk #4 succeeded at 51 (offset 5 lines).
Hunk #5 succeeded at 74 (offset 5 lines).
Hunk #6 succeeded at 111 (offset 5 lines).
Hunk #7 succeeded at 201 (offset 8 lines).
Hunk #8 succeeded at 212 with fuzz 1 (offset 8 lines).
Hunk #9 succeeded at 243 (offset 8 lines).
Hunk #10 succeeded at 292 (offset 8 lines).
Hunk #11 succeeded at 324 (offset 8 lines).
Hunk #12 succeeded at 342 (offset 8 lines).
Hunk #13 succeeded at 394 (offset 8 lines).
Hunk #14 succeeded at 419 (offset 8 lines).
Hunk #15 succeeded at 503 (offset 8 lines).
Hunk #16 succeeded at 577 (offset 8 lines).
Hunk #17 succeeded at 586 (offset 8 lines).
Hunk #18 succeeded at 727 (offset -1 lines).
Hunk #19 succeeded at 854 (offset -1 lines).
Hunk #20 succeeded at 916 (offset -1 lines).
Hunk #21 FAILED at 925.
Hunk #22 succeeded at 1078 (offset 5 lines).
Hunk #23 succeeded at 1204 with fuzz 1 (offset 5 lines).
Hunk #24 succeeded at 1221 with fuzz 1 (offset 8 lines).
Hunk #25 succeeded at 1254 with fuzz 2 (offset 8 lines).
Hunk #26 succeeded at 1273 with fuzz 2 (offset 8 lines).
Hunk #27 succeeded at 1292 with fuzz 2 (offset 8 lines).
Hunk #28 succeeded at 1303 with fuzz 1 (offset 8 lines).
Hunk #29 succeeded at 1332 with fuzz 2 (offset 8 lines).
Hunk #30 succeeded at 1357 (offset 8 lines).
Hunk #31 succeeded at 1463 (offset 8 lines).
Hunk #32 succeeded at 1521 (offset 8 lines).
Hunk #33 succeeded at 1606 (offset 8 lines).
Hunk #34 succeeded at 1653 (offset 8 lines).
Hunk #35 succeeded at 1736 (offset 8 lines).
Hunk #36 succeeded at 1836 (offset 8 lines).
Hunk #37 FAILED at 1983.
Hunk #38 succeeded at 2020 with fuzz 1 (offset 22 lines).
Hunk #39 succeeded at 2031 (offset 22 lines).
Hunk #40 succeeded at 2114 (offset 22 lines).
Hunk #41 succeeded at 2126 (offset 22 lines).
Hunk #42 succeeded at 2143 (offset 22 lines).
Hunk #43 succeeded at 2151 (offset 22 lines).
Hunk #44 succeeded at 2166 (offset 22 lines).
Hunk #45 succeeded at 2193 (offset 22 lines).
Hunk #46 succeeded at 2208 (offset 22 lines).
Hunk #47 succeeded at 2223 (offset 22 lines).
Hunk #48 succeeded at 2261 (offset 22 lines).
Hunk #49 succeeded at 2271 (offset 22 lines).
Hunk #50 succeeded at 2286 (offset 22 lines).
Hunk #51 succeeded at 2296 (offset 22 lines).
Hunk #52 succeeded at 2306 (offset 22 lines).
Hunk #53 succeeded at 2330 (offset 22 lines).
Hunk #54 succeeded at 2404 (offset 22 lines).
Hunk #55 succeeded at 2422 (offset 22 lines).
Hunk #56 succeeded at 2433 (offset 22 lines).
Hunk #57 succeeded at 2443 (offset 22 lines).
Hunk #58 succeeded at 2470 (offset 26 lines).
Hunk #59 succeeded at 2485 (offset 26 lines).
Hunk #60 succeeded at 2512 (offset 26 lines).
Hunk #61 succeeded at 2533 (offset 26 lines).
Hunk #62 succeeded at 2566 (offset 26 lines).
Hunk #63 succeeded at 2598 with fuzz 1 (offset 26 lines).
Hunk #64 succeeded at 2636 (offset 26 lines).
Hunk #65 succeeded at 2661 (offset 26 lines).
Hunk #66 succeeded at 2699 (offset 26 lines).
Hunk #67 succeeded at 2726 (offset 26 lines).
Hunk #68 succeeded at 2764 (offset 26 lines).
Hunk #69 succeeded at 2781 (offset 26 lines).
Hunk #70 succeeded at 2880 with fuzz 2 (offset 22 lines).
3 out of 70 hunks FAILED -- saving rejects to file src/poetry/core/_vendor/attr/_make.py.rej
patching file src/poetry/core/_vendor/attr/_next_gen.py
Hunk #5 succeeded at 170 (offset 1 line).
Hunk #6 succeeded at 195 (offset 6 lines).
patching file src/poetry/core/_vendor/attr/converters.py
patching file src/poetry/core/_vendor/attr/validators.py
Hunk #1 succeeded at 13 (offset 1 line).
Hunk #2 succeeded at 32 (offset -5 lines).
Hunk #3 succeeded at 121 (offset -5 lines).
Hunk #4 succeeded at 397 (offset 6 lines).
Hunk #5 succeeded at 554 (offset 6 lines).
Hunk #6 succeeded at 585 (offset 6 lines).
Hunk #7 succeeded at 598 (offset 6 lines).
patching file src/poetry/core/_vendor/attrs/__init__.py
Hunk #1 succeeded at 3 with fuzz 2.
Hunk #2 succeeded at 39 (offset -9 lines).
patching file src/poetry/core/_vendor/packaging/__about__.py
patching file src/poetry/core/_vendor/packaging/__init__.py
Hunk #1 FAILED at 2.
1 out of 1 hunk FAILED -- saving rejects to file src/poetry/core/_vendor/packaging/__init__.py.rej
patching file src/poetry/core/_vendor/packaging/_elffile.py
patching file src/poetry/core/_vendor/packaging/_parser.py
Hunk #5 FAILED at 210.
1 out of 5 hunks FAILED -- saving rejects to file src/poetry/core/_vendor/packaging/_parser.py.rej
patching file src/poetry/core/_vendor/packaging/_tokenizer.py
patching file src/poetry/core/_vendor/packaging/markers.py
Hunk #1 succeeded at 244 (offset 7 lines).
patching file src/poetry/core/_vendor/packaging/specifiers.py
Hunk #6 succeeded at 568 (offset 3 lines).
Hunk #7 succeeded at 609 (offset 3 lines).
Hunk #8 succeeded at 918 (offset 3 lines).
Hunk #9 succeeded at 975 (offset 3 lines).
patching file src/poetry/core/_vendor/packaging/tags.py
patching file src/poetry/core/_vendor/pyrsistent/_immutable.py
patching file src/poetry/core/_vendor/vendor.txt
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file src/poetry/core/_vendor/vendor.txt.rej
patching file vendors/poetry.lock
Hunk #1 FAILED at 2.
Hunk #2 FAILED at 36.
Hunk #3 FAILED at 102.
Hunk #4 succeeded at 129 (offset 3 lines).
3 out of 4 hunks FAILED -- saving rejects to file vendors/poetry.lock.rej
error: builder for '/nix/store/mqrsr3ikq3m3dl362vg626d57zava4py-python3.10-poetry-core-1.6.1.drv' failed with exit code 1;
       last 10 log lines:
       > patching file src/poetry/core/_vendor/pyrsistent/_immutable.py
       > patching file src/poetry/core/_vendor/vendor.txt
       > Hunk #1 FAILED at 1.
       > 1 out of 1 hunk FAILED -- saving rejects to file src/poetry/core/_vendor/vendor.txt.rej
       > patching file vendors/poetry.lock
       > Hunk #1 FAILED at 2.
       > Hunk #2 FAILED at 36.
       > Hunk #3 FAILED at 102.
       > Hunk #4 succeeded at 129 (offset 3 lines).
       > 3 out of 4 hunks FAILED -- saving rejects to file vendors/poetry.lock.rej
       For full logs, run 'nix-store -l /nix/store/mqrsr3ikq3m3dl362vg626d57zava4py-python3.10-poetry-core-1.6.1.drv'.
error: 1 dependencies of derivation '/nix/store/9j21d4dpm2vnsgh0lchbf0nb1ll0a56a-python3.10-poetry-1.5.1.drv' failed to build
```

### Additional context

Tested on a MacOS 12.6.7 (Monterey) on a MacBook Pro 2016 (x86)

### Notify maintainers

@dotlambda #233393 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/bd17pqb2z8y82zymlpp84wayyy7i8dfv-DarwinTools-1
  /nix/store/jcjv7zlili6kkzkiyl1nfgc9vwk0vc84-nix-info
copying path '/nix/store/bd17pqb2z8y82zymlpp84wayyy7i8dfv-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/jcjv7zlili6kkzkiyl1nfgc9vwk0vc84-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242846
