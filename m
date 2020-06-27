From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] libvncserver: 0.9.12 -> 0.9.13 (security, backport)
Date: Sat, 27 Jun 2020 23:51:43 +0000
Message-ID: <91664.c650650799@nixpkgs.nixlore.dev>
In-Reply-To: <91664@nixpkgs.nixlore.dev>
References: <91664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91664#issuecomment-650650799
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 91664` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- blink

  10 packages built:
- aqemu

- gnome3.gnome-control-center (gnome3.gnome_control_center)

- gnome3.gnome-remote-desktop

- krdc (kdeApplications.krdc)

- krfb (kdeApplications.krfb)

- libvncserver

- remmina

- virt-manager-qt

- virtscreen

- x11vnc

`blink` failure is this dependency:
```
builder for '/nix/store/x0797xb0msdnpv7pbkj8cm1v4yv5qk8s-python2.7-python-otr-1.2.0.drv' failed with exit code 1; last 10 log lines:
  ImportError: No module named zope.interface
  
  
  ----------------------------------------------------------------------
  Ran 1 test in 0.000s
  
  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  builder for '/nix/store/x0797xb0msdnpv7pbkj8cm1v4yv5qk8s-python2.7-python-otr-1.2.0.drv' failed with exit code 1
```
Seems unrelated.
