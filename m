From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Wed, 08 Feb 2023 07:41:00 +0000
Message-ID: <208866.c1422166435@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1422166435
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I get following error when trying to compile workbench
```
       > [28/30] Compiling C object src/Previewer/workbench-vala-previewer.p/meson-generated_previewer.c.o
       > [29/30] Linking target src/Previewer/workbench-vala-previewer
       > [30/30] Generating src/gjspack with a custom command
       > FAILED: src/re.sonny.Workbench.src.gresource
       > /build/source/src/../troll/gjspack/bin/gjspack --appid=re.sonny.Workbench --prefix /re/sonny/Workbench --resource-root /build/source --blueprint-compiler /nix/store/2p9zl4sz7ndvi5qm5fb760k8irnnwkn8-blueprint-compiler-0.6.0/bin/blueprint-compiler --no-executable ../src/main.js --potfiles ../src/../po/POTFILES src
       > ninja: build stopped: subcommand failed.
```
There is no further output why this command is failing.

Can someone familiar with packaging GTK Vala apps help out with this issue? @austinbutler @chuangzhu @hqurve
