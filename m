From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 23.1.4 -> 23.2.6, 22.3 -> 22.3.4.16, 21.3.8.3 -> 21.3.8.21
Date: Wed, 03 Mar 2021 23:44:08 +0000
Message-ID: <114589.c790156323@nixpkgs.nixlore.dev>
In-Reply-To: <114589@nixpkgs.nixlore.dev>
References: <114589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114589#issuecomment-790156323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failure on darwin:
```
builder for '/nix/store/yri62xycqh3xi1f1kjkh9mlv6d40fgs6-erlang-20.3.8.9.drv' failed with exit code 1; last 10 log lines:
  checking for env... /usr/bin/env
  checking for GNU make... yes (make)
  checking for a BSD-compatible install... /nix/store/cpvjym13fdglv6zmdr5xav20g5rbafbx-coreutils-8.32/bin/install -c
  checking whether ln -s works... yes
  checking for ranlib... ranlib
  checking ERTS version... 9.3.3.3
  checking OTP release... 20
  checking OTP version... 20.3.8.9
  ./configure: line 3902: sw_vers: command not found
  configure: error: Failed to execute 'sw_vers'; please provide it in PATH
```
