From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.spsdk: fix build by relaxing versions
Date: Sat, 03 Dec 2022 21:19:53 +0000
Message-ID: <203343.c1336260036@nixpkgs.nixlore.dev>
In-Reply-To: <203343@nixpkgs.nixlore.dev>
References: <203343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203343#issuecomment-1336260036
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Python 3.9:
```
error: build of '/nix/store/7lcrygki8f6jlhljiimi13d2b4raak70-python3.9-spsdk-1.6.3.drv' on 'ssh://nix-community-build01' failed: builder for '/nix/store/7lcrygki8f6jlhljiimi13d2b4raak70-python3.9-spsdk-1.6.3.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > usage: nix_run_setup [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
       >    or: nix_run_setup --help [cmd1 cmd2 ...]
       >    or: nix_run_setup --help-commands
       >    or: nix_run_setup cmd --help
       >
       > error: invalid command 'bdist_wheel'
       For full logs, run 'nix log /nix/store/7lcrygki8f6jlhljiimi13d2b4raak70-python3.9-spsdk-1.6.3.drv'.
error: builder for '/nix/store/7lcrygki8f6jlhljiimi13d2b4raak70-python3.9-spsdk-1.6.3.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > usage: nix_run_setup [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
       >    or: nix_run_setup --help [cmd1 cmd2 ...]
       >    or: nix_run_setup --help-commands
       >    or: nix_run_setup cmd --help
       >
       > error: invalid command 'bdist_wheel'
       For full logs, run 'nix log /nix/store/7lcrygki8f6jlhljiimi13d2b4raak70-python3.9-spsdk-1.6.3.drv'.
error: 1 dependencies of derivation '/nix/store/bicqydc8as91f1g107lc4zvz4sgbk3ks-review-shell.drv' failed to build
```
