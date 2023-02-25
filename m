From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Sat, 25 Feb 2023 09:46:46 +0000
Message-ID: <212828.c1445042996@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1445042996
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the instructions.
```
(gdb) set args -v
(gdb) run
Starting program: /nix/store/ci427rkxhdv3hhdbczlrqyh3j7gs793n-plasma-workspace-5.27.0/bin/.plasmashell-wrapped -v
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/libthread_db.so.1".
[New Thread 0x7ffff0714640 (LWP 12369)]
[New Thread 0x7fffeff13640 (LWP 12370)]
[New Thread 0x7fffed5c3640 (LWP 12371)]
[New Thread 0x7fffecdc2640 (LWP 12372)]
[New Thread 0x7fffd80f2640 (LWP 12373)]
[New Thread 0x7fffd78f1640 (LWP 12374)]
[New Thread 0x7fffd70f0640 (LWP 12375)]
[New Thread 0x7fffd68ef640 (LWP 12376)]
[New Thread 0x7fffd60ee640 (LWP 12377)]
[New Thread 0x7fffd58ed640 (LWP 12378)]
[New Thread 0x7fffd50ec640 (LWP 12379)]
[New Thread 0x7fffd48eb640 (LWP 12380)]
[New Thread 0x7fffb7fff640 (LWP 12381)]
[New Thread 0x7fffb77fe640 (LWP 12382)]
[New Thread 0x7fffb6ffd640 (LWP 12383)]
plasmashell 5.27.0
[Thread 0x7fffb6ffd640 (LWP 12383) exited]
 
Thread 2 "QDBusConnection" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7ffff0714640 (LWP 12369)]
0x00007ffff52585ed in QObject::disconnect(QObject const*, char const*, QObject const*, char const*) () from /nix/store/qmyb6l940xapdl8ijl49if1rilq37qjz-qtbase-5.15.8/lib/libQt5Core.so.5
(gdb) 
```
