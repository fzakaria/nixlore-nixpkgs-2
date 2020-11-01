From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: 1.4.1 -> 1.5.1
Date: Sun, 01 Nov 2020 02:20:47 +0000
Message-ID: <102263.c720016211@nixpkgs.nixlore.dev>
In-Reply-To: <102263@nixpkgs.nixlore.dev>
References: <102263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102263#issuecomment-720016211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102263` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- julius
```
[ 37%] Building C object test/CMakeFiles/autopilot.dir/__/src/scenario/request.c.o
[ 38%] Building C object test/CMakeFiles/autopilot.dir/__/src/sound/city.c.o
[ 38%] Building C object test/CMakeFiles/autopilot.dir/__/src/sound/effect.c.o
[ 38%] Building C object test/CMakeFiles/autopilot.dir/__/src/sound/music.c.o
[ 38%] Building C object test/CMakeFiles/autopilot.dir/__/src/sound/speech.c.o
[ 38%] Building C object test/CMakeFiles/autopilot.dir/__/src/sound/system.c.o
[ 39%] Building C object test/CMakeFiles/autopilot.dir/__/src/editor/editor.c.o
[ 39%] Building C object test/CMakeFiles/autopilot.dir/__/src/editor/tool.c.o
[ 39%] Building C object test/CMakeFiles/autopilot.dir/__/src/editor/tool_restriction.c.o
[ 39%] Linking C executable autopilot
ld: warning: passed two min versions (10.10.0, 10.12) for platform macOS. Using 10.12.
[ 39%] Built target autopilot
make: *** [Makefile:160: all] Error 2
```
