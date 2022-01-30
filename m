From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_GNOME:_41.2_=E2=86=92_41.3?=
Date: Sun, 30 Jan 2022 19:21:51 +0000
Message-ID: <157350.r867194909@nixpkgs.nixlore.dev>
In-Reply-To: <157350@nixpkgs.nixlore.dev>
References: <157350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157350#pullrequestreview-867194909
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is now this PR fails to build:
```
applying patch /nix/store/d9iqkfpahq8hci53n1hsr09hq0qwnq41-fix-paths.patch
patching file gnome-session/gnome-session.in
Hunk #1 FAILED at 3.
1 out of 1 hunk FAILED -- saving rejects to file gnome-session/gnome-session.in.rej
patching file gnome-session/main.c
error: builder for '/nix/store/xqrwrf8q36qr9jq30d4qysbw2l7l1534-gnome-session-41.3.drv' failed with exit code 1
```
I tested on x86_64 linux
