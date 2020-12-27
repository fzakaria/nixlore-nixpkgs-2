From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 0.5.2 -> 1.0.0
Date: Sun, 27 Dec 2020 11:43:49 +0000
Message-ID: <102973.c751457599@nixpkgs.nixlore.dev>
In-Reply-To: <102973@nixpkgs.nixlore.dev>
References: <102973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102973#issuecomment-751457599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102973` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- matrix-appservice-discord
```
    version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
  File "/nix/store/pjacii8rznr3igdv433a4na0g2y3nxxf-nodejs-14.15.3/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 1320, in CLTVersion
    output = GetStdout(['/usr/sbin/pkgutil', '--pkg-info', key])
  File "/nix/store/pjacii8rznr3igdv433a4na0g2y3nxxf-nodejs-14.15.3/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 1342, in GetStdout
    job = subprocess.Popen(cmdlist, stdout=subprocess.PIPE)
  File "/nix/store/60ficlmwyiwvkmyzarjz2p8xfxpyk5if-python-2.7.18/lib/python2.7/subprocess.py", line 394, in __init__
    errread, errwrite)
  File "/nix/store/60ficlmwyiwvkmyzarjz2p8xfxpyk5if-python-2.7.18/lib/python2.7/subprocess.py", line 1047, in _execute_child
    raise child_exception
OSError: [Errno 1] Operation not permitted
gyp ERR! configure error
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack     at ChildProcess.onCpExit (/nix/store/pjacii8rznr3igdv433a4na0g2y3nxxf-nodejs-14.15.3/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:351:16)
gyp ERR! stack     at ChildProcess.emit (events.js:315:20)
gyp ERR! stack     at Process.ChildProcess._handle.onexit (internal/child_process.js:277:12)
gyp ERR! System Darwin 19.6.0
gyp ERR! command "/nix/store/pjacii8rznr3igdv433a4na0g2y3nxxf-nodejs-14.15.3/bin/node" "/nix/store/pjacii8rznr3igdv433a4na0g2y3nxxf-nodejs-14.15.3/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild" "--release"
gyp ERR! cwd /private/tmp/nix-build-matrix-appservice-discord-modules-1.0.0.drv-0/node_modules/better-sqlite3
gyp ERR! node -v v14.15.3
gyp ERR! node-gyp -v v5.1.0
gyp ERR! not ok
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! better-sqlite3@7.1.1 build-release: `node-gyp rebuild --release`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the better-sqlite3@7.1.1 build-release script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-matrix-appservice-discord-modules-1.0.0.drv-0/yarn_home/.npm/_logs/2020-12-27T11_43_21_878Z-debug.log

builder for '/nix/store/x0dixcfhpbmb27kzlh2bw5dk6i0lk8fs-matrix-appservice-discord-modules-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/ywdzvyg0m9j8ssvz2xy70h0kypvj9q7d-matrix-appservice-discord-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ywdzvyg0m9j8ssvz2xy70h0kypvj9q7d-matrix-appservice-discord-1.0.0.drv' failed
```
