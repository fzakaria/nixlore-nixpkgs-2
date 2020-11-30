From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.blessed: 1.17.11 -> 1.17.12
Date: Mon, 30 Nov 2020 15:50:51 +0000
Message-ID: <105427.c735870559@nixpkgs.nixlore.dev>
In-Reply-To: <105427@nixpkgs.nixlore.dev>
References: <105427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105427#issuecomment-735870559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105427` [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- mailman-web
- python37Packages.mailman-web
- python37Packages.optuna
- python37Packages.toggl-cli
- python38Packages.mailman-web
- python38Packages.toggl-cli

  4 packages failed to build:

- python37Packages.dask-xgboost
- python37Packages.xgboost
- python38Packages.dask-xgboost
- python38Packages.xgboost

  13 packages built:

- awsebcli
- python27Packages.blessed
- python27Packages.inquirer
- python37Packages.blessed
- python37Packages.datatable
- python37Packages.django-q
- python37Packages.inquirer
- python37Packages.myfitnesspal
- python38Packages.blessed
- python38Packages.datatable
- python38Packages.django-q
- python38Packages.inquirer
- python38Packages.myfitnesspal
```
      output=out, stderr=err)                                                                                                                                                                 graphviz.backend.CalledProcessError: Command '['/nix/store/y1z0gck5wzrxzxir7n2dk6sr9nf8ymsd-graphviz-2.42.2/bin/dot', '-Tpng']' died with <Signals.SIGSEGV: 11>. [stderr: b'2020-11-30 15:38:05.449 dot[78371:543157] XType: failed to connect - Error Domain=NSCocoaErrorDomain Code=4099 "The connection to service on pid 0 named com.apple.fonts was invalidated." UserInfo={NSDebugDescription=The connection to service on pid 0 named com.apple.fonts was invalidated.}\n2020-11-30 15:38:05.449 dot[78371:543157] Font server protocol version mismatch (expected:5 got:0), falling back to local fonts\n2020-11-30 15:38:05.449 dot[78371:543157] XType: unable to make a connection to the font daemon!\n2020-11-30 15:38:05.449 dot[78371:543157] registering /System/Library/Fonts/*, /System/Library/Fonts/Base/*, and /System/Library/Fonts/Supplemental/* locally\n2020-11-30 15:38:05.450 dot[78371:543157] XType: unable to find LucidaGrande in registry. This will likely wreak havoc!\n2020-11-30 15:38:05.450 dot[78371:543157] Could not retrieve fonts from the server! Registering system fonts locally...\n']                                  -------------------- >> begin captured logging << --------------------                                                                                                                      graphviz.backend: DEBUG: run ['/nix/store/y1z0gck5wzrxzxir7n2dk6sr9nf8ymsd-graphviz-2.42.2/bin/dot', '-Tpng']                                                                               --------------------- >> end captured logging << ---------------------                                                                                                                                                                                                                                                                                                                  ----------------------------------------------------------------------                                                                                                                      Ran 81 tests in 554.511s                                                                                                                                                                                                                                                                                                                                                                FAILED (errors=2)                                                                                                                                                                         cannot build derivation '/nix/store/wx1p9fzgfwc678rf0mjsvjq4mb8118kh-python3.7-dask-xgboost-0.1.11.drv': 1 dependencies couldn't be built                                                   builder for '/nix/store/iq6vwf4wd16fil1b5y6d8wa9czrllgm0-python3.8-xgboost-0.90.drv' failed with exit code 1; last 10 log lines:                                                                  raise CalledProcessError(proc.returncode, cmd,                                                                                                                                          graphviz.backend.CalledProcessError: Command '['/nix/store/y1z0gck5wzrxzxir7n2dk6sr9nf8ymsd-graphviz-2.42.2/bin/dot', '-Tpng']' died with <Signals.SIGSEGV: 11>. [stderr: b'2020-11-30 15:38:25.846 dot[78381:543283] XType: failed to connect - Error Domain=NSCocoaErrorDomain Code=4099 "The connection to service on pid 0 named com.apple.fonts was invalidated." UserInfo={NSDebugDescription=The connection to service on pid 0 named com.apple.fonts was invalidated.}\n2020-11-30 15:38:25.846 dot[78381:543283] Font server protocol version mismatch (expected:5 got:0), falling back to local fonts\n2020-11-30 15:38:25.846 dot[78381:543283] XType: unable to make a connection to the font daemon!\n2020-11-30 15:38:25.846 dot[78381:543283] registering /System/Library/Fonts/*, /System/Library/Fonts/Base/*, and /System/Library/Fonts/Supplemental/* locally\n2020-11-30 15:38:25.846 dot[78381:543283] XType: unable to find LucidaGrande in registry. This will likely wreak havoc!\n2020-11-30 15:38:25.846 dot[78381:543283] Could not retrieve fonts from the server! Registering system fonts locally...\n']                                  -------------------- >> begin captured logging << --------------------                                                                                                                      graphviz.backend: DEBUG: run ['/nix/store/y1z0gck5wzrxzxir7n2dk6sr9nf8ymsd-graphviz-2.42.2/bin/dot', '-Tpng']                                                                               --------------------- >> end captured logging << ---------------------                                                                                                                                                                                                                                                                                                                  ----------------------------------------------------------------------                                                                                                                      Ran 81 tests in 576.976s
```
