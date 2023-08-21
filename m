From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatcam: 8.5 -> unstable-2022-02-02
Date: Mon, 21 Aug 2023 08:44:31 +0000
Message-ID: <248004.c1685908388@nixpkgs.nixlore.dev>
In-Reply-To: <248004@nixpkgs.nixlore.dev>
References: <248004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248004#issuecomment-1685908388
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/h1myk825hzv7v99xk6mpjpsarzvly2kp-flatcam-unstable-2022-02-02.drv' failed with exit code 2;
       last 10 log lines:
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > no configure script, doing nothing
       > installing
       > patching script interpreter paths in .
       > ./tests/canvas/prof.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
       > ./assets/linux/flatcam-beta: interpreter directive changed from "#!/bin/bash" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/bash"
       > install flags: SHELL=/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/bash USER_ID=0 LOCAL_PATH=/build/source/. INSTALL_PATH=/nix/store/8zjb0z5df61r01s99w0y9rkp2mqlsyhq-flatcam-unstable-2022-02-02/share/flatcam APPS_PATH=/nix/store/8zjb0z5df61r01s99w0y9rkp2mqlsyhq-flatcam-unstable-2022-02-02/share/applications install
       > Current python version is 3.10
       > Makefile:22: *** You must have at least 3.5 installed.  Stop.
```
🤔
