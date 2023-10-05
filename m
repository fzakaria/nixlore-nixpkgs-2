From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neatvnc: 0.6.0 -> 0.7.0, wayvnc: 0.6.2 -> 0.7.1
Date: Thu, 05 Oct 2023 19:16:03 +0000
Message-ID: <259104.c1749501498@nixpkgs.nixlore.dev>
In-Reply-To: <259104@nixpkgs.nixlore.dev>
References: <259104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259104#issuecomment-1749501498
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weston didn't seem to find neatvnc now, but I checked and wayvnc can read the new config with RSA and relative paths:

```
╰─λ ./results/wayvnc/bin/wayvnc -vL trace --config ~/.secrets/wayvnc.config -o DP-2
Info: Capturing output DP-2
Info: >> Samsung Electric Company LU28R55 HX5R701479 (DP-2) 3840x2160+0x0 Power:ON
DEBUG: ../src/server.c: 1805: Trying address: 10.100.0.2
DEBUG: ../src/server.c: 1825: Successfully bound to address
Info: Listening for connections on 10.100.0.2:5900
DEBUG: ../src/ctl-server.c: 751: Initializing wayvncctl socket: /run/user/1001/wayvncctl
```
