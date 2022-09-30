From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalld: 1.2.0 -> 1.2.1
Date: Fri, 30 Sep 2022 06:55:20 +0000
Message-ID: <193523.c1263180803@nixpkgs.nixlore.dev>
In-Reply-To: <193523@nixpkgs.nixlore.dev>
References: <193523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193523#issuecomment-1263180803
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be an dependency issue:
```

[nix-shell:~/.cache/nixpkgs-review/pr-193523]$ ./results/firewalld/bin/firewall-applet 
Traceback (most recent call last):
  File "/nix/store/abgp7qbhqr7dcn86jhrzqqlpadmw87fb-firewalld-1.2.1/bin/.firewall-applet-wrapped", line 25, in <module>
    from PyQt5 import QtGui, QtCore, QtWidgets
ModuleNotFoundError: No module named 'PyQt5'
```
