From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rarely, my system can't run any new graphical application and gives me errors like "Cannot open display"
Date: Thu, 06 Oct 2022 08:34:51 +0000
Message-ID: <110494.c1269586886@nixpkgs.nixlore.dev>
In-Reply-To: <110494@nixpkgs.nixlore.dev>
References: <110494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110494#issuecomment-1269586886
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to always happen to me with KDE partition-manager:
```
Oct 06 09:31:35 thor systemd[1978]: Started KDE Partition Manager - Partition Editor.
Oct 06 09:31:35 thor kernel: show_signal_msg: 70 callbacks suppressed
Oct 06 09:31:35 thor kernel: QDBusConnection[4070]: segfault at 7efca20a0a88 ip 00007efcb5f6520c sp 00007efca28a98d0 error 4 in libQt5Core.so.5.15.3[7efcb5d03000+313000]
Oct 06 09:31:35 thor kernel: Code: 06 00 00 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 a1 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 43 c5 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
Oct 06 09:31:35 thor systemd[1]: Created slice Slice /system/systemd-coredump.
Oct 06 09:31:35 thor systemd[1]: Started Process Core Dump (PID 4071/UID 0).
Oct 06 09:31:35 thor systemd-coredump[4075]: [🡕] Process 4068 (..partitionmana) of user 1000 dumped core.
```
