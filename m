From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonFull: add BlueZ support
Date: Mon, 22 Jun 2020 11:31:29 +0000
Message-ID: <91281.c647459148@nixpkgs.nixlore.dev>
In-Reply-To: <91281@nixpkgs.nixlore.dev>
References: <91281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91281#issuecomment-647459148
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 91281` [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:
- python35Full

- python36Full

- python37Full

- python3Full (python38Full)

- python39Full
```
[nix-shell:~/.cache/nixpkgs-review/pr-91281]$ ./results/python3Full/bin/python
Python 3.8.3 (default, May 13 2020, 19:59:26) 
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import socket
>>> socket.AF_BLUETOOTH
<AddressFamily.AF_BLUETOOTH: 31>
```
