From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: unity account signup fails when firewall is enabled
Date: Tue, 13 Jun 2023 14:22:44 +0000
Message-ID: <223127.c1589419025@nixpkgs.nixlore.dev>
In-Reply-To: <223127@nixpkgs.nixlore.dev>
References: <223127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223127#issuecomment-1589419025
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem, but I can’t even get the browser to open the page, nothing happens when I press `Sign in`.

Command I’m using:
```
$ nix run github:NixOs/nixpkgs/nixpkgs-unstable#unityhub --impure
did not find extension DRI_Mesa version 1
failed to bind extensions
MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
did not find extension DRI_Mesa version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
APPIMAGE env is not defined, current application is not an AppImage
```
I also tried to run `strace` to see if it gives some more info… but no call is made at all after clicking the sign-in button.
