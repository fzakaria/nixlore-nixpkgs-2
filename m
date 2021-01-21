From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.16.10 -> 9.16.11
Date: Thu, 21 Jan 2021 18:46:14 +0000
Message-ID: <110369.c764858607@nixpkgs.nixlore.dev>
In-Reply-To: <110369@nixpkgs.nixlore.dev>
References: <110369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110369#issuecomment-764858607
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 110369` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  1 package failed to build:

- dwm-status

  25 packages built:

- acme-sh
- autofs5
- bashSnippets
- bind
- blueberry
- check-wmiplus
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- dnsutils
- host
- inxi
- monitoring-plugins
- nmapsi4
- python37Packages.xapp
- python38Packages.xapp
- python39Packages.xapp
- sssd
- testssl
- twa
```
builder for '/nix/store/zc0rynajvqkqpnyrkg3pnzy2987m7m7n-dwm-status-1.7.1.drv' failed with exit code 101; last 10 log lines:
      |                                                       ^^^^^^^^^^^^
  
  error: aborting due to 147 previous errors
  
  For more information about this error, try `rustc --explain E0277`.
  error: could not compile `uom`
  
  To learn more, run the command again with --verbose.
  warning: build failed, waiting for other jobs to finish...
  error: build failed
```
dwm-status was already broken on master, so this update doesn't change anything
