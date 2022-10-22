From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.playwright: fix path to firefox
Date: Sat, 22 Oct 2022 23:22:44 +0000
Message-ID: <197291.c1287945439@nixpkgs.nixlore.dev>
In-Reply-To: <197291@nixpkgs.nixlore.dev>
References: <197291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197291#issuecomment-1287945439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails with but I am not sure if that is related to my environment or the package:
```
PLAYWRIGHT_BROWSERS_PATH=/nix/store/wk2m6czygjgg8y18x9956lxbafi3w891-playwright-browsers ./result/bin/playwright open https://google.ca -b ff
[: Browser.enable): Browser closed.
==================== Browser output: ====================
<launching> /nix/store/wk2m6czygjgg8y18x9956lxbafi3w891-playwright-browsers/firefox-1357/firefox/firefox -no-remote -wait-for-browser -foreground -profile /tmp/playwright_firefoxdev_profile-ygvwq7 -juggler-pipe -silent
<launched> pid=1462171
[pid=1462171][err] ATTENTION: default value of option mesa_glthread overridden by environment.
[pid=1462171][err] ATTENTION: default value of option mesa_glthread overridden by environment.
[pid=1462171][err] ATTENTION: default value of option mesa_glthread overridden by environment.
[pid=1462171][err] ATTENTION: default value of option mesa_glthread overridden by environment.
[pid=1462171] <process did exit: exitCode=0, signal=null>
[pid=1462171] starting temporary directories cleanup
=========================== logs ===========================
<launching> /nix/store/wk2m6czygjgg8y18x9956lxbafi3w891-playwright-browsers/firefox-1357/firefox/firefox -no-remote -wait-for-browser -foreground -profile /tmp/playwright_firefoxdev_profile-ygvwq7 -juggler-pipe -silent
<launched> pid=1462171
[pid=1462171][err] ATTENTION: default value of option mesa_glthread overridden by environment.
[pid=1462171][err] ATTENTION: default value of option mesa_glthread overridden by environment.
[pid=1462171][err] ATTENTION: default value of option mesa_glthread overridden by environment.
[pid=1462171][err] ATTENTION: default value of option mesa_glthread overridden by environment.
[pid=1462171] <process did exit: exitCode=0, signal=null>
[pid=1462171] starting temporary directories cleanup
============================================================
] {
  name: 'Error'
}
```
