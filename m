From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Sat, 25 Feb 2023 12:32:56 +0000
Message-ID: <212828.c1445103552@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1445103552
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the bt
```
(gdb) bt
#0  0x00007ffff52585ed in QObject::disconnect(QObject const*, char const*, QObject const*, char const*) () from /nix/store/qmyb6l940xapdl8ijl49if1rilq37qjz-qtbase-5.15.8/lib/libQt5Core.so.5
#1  0x00007ffff5bae9e8 in ?? ()
   from /nix/store/qmyb6l940xapdl8ijl49if1rilq37qjz-qtbase-5.15.8/lib/libQt5DBus.so.5
#2  0x00007ffff5ba0527 in ?? ()
   from /nix/store/qmyb6l940xapdl8ijl49if1rilq37qjz-qtbase-5.15.8/lib/libQt5DBus.so.5
#3  0x00007ffff50335fc in ?? ()
   from /nix/store/qmyb6l940xapdl8ijl49if1rilq37qjz-qtbase-5.15.8/lib/libQt5Core.so.5
#4  0x00007ffff4abde86 in start_thread ()
   from /nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/libc.so.6
#5  0x00007ffff4b44d30 in clone3 ()
   from /nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/libc.so.6
(gdb)
```
Ok I will try to create an issue in the KDE bug tracker.

Are you saying that latte-dock works perfectly well on NixOS on your side, in the current state? Can you share your nix config?

EDIT: How do I install debug symbols on NixOS?
