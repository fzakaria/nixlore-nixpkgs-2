From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 22.7.0 -> 23.6.0
Date: Wed, 05 Jul 2023 17:09:00 +0000
Message-ID: <241647.c1622162818@nixpkgs.nixlore.dev>
In-Reply-To: <241647@nixpkgs.nixlore.dev>
References: <241647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241647#issuecomment-1622162818
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on unstable wayland/sway + nvidia I got
```
/xv/x11] Error code: 3, request code: 12, minor code: 0
[vo/xv/x11] X11 error: BadWindow (invalid Window parameter)
[vo/xv/x11] Type: 0, display: 0x7fa9c8044950, resourceid: 600002, serial: 24
[vo/xv/x11] Error code: 3, request code: 12, minor code: 0
[vo/xv] No Xvideo support found.
X Error of failed request:  BadWindow (invalid Window parameter)
  Major opcode of failed request:  10 (X_UnmapWindow)
  Resource id in failed request:  0x600002
  Serial number of failed request:  40
  Current serial number in output stream:  44
```
on starting a video. Not sure if that was previoulsy the case.
