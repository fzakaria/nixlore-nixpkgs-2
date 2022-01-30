From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.loguru: 0.5.3 -> 0.6.0
Date: Sun, 30 Jan 2022 01:13:26 +0000
Message-ID: <157337.c1025031169@nixpkgs.nixlore.dev>
In-Reply-To: <157337@nixpkgs.nixlore.dev>
References: <157337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157337#issuecomment-1025031169
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 157337` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- flexget

  14 packages built:

- deltachat-cursed
- home-assistant-component-tests.hive
- mpdevil
- patray
- python310Packages.aria2p
- python310Packages.loguru
- python310Packages.notify-py
- python310Packages.pyhiveapi
- python310Packages.toggl-cli
- python39Packages.aria2p
- python39Packages.loguru
- python39Packages.notify-py
- python39Packages.pyhiveapi
- python39Packages.toggl-cli

Failure (which is unrelated):
```
error: builder for '/nix/store/6mgrr22d3z0c3d139ymy4dm0rxpn4s35-python3.9-transmission-rpc-3.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'transmission_rpc-3.3.0.dist-info/top_level.txt'
       > adding 'transmission_rpc-3.3.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/transmission-rpc-3.3.0/dist /build/transmission-rpc-3.3.0
       > Processing ./transmission_rpc-3.3.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement typing-extensions<4.0.0.0,>=3.7.4.2 (from transmission-rpc) (from versions: none)
       > ERROR: No matching distribution found for typing-extensions<4.0.0.0,>=3.7.4.2
       For full logs, run 'nix log /nix/store/6mgrr22d3z0c3d139ymy4dm0rxpn4s35-python3.9-transmission-rpc-3.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/3pv659k4mwjzb5lhyb9dcc9qqwnxwq28-flexget-3.2.15.drv' failed to build
cannot build on 'ssh://pn50': error: cannot connect to 'pn50': Host key verification failed.
error: 1 dependencies of derivation '/nix/store/f4vscnmbdmqrv9fns10b95w5ajr052gn-review-shell.drv' failed to build
```
