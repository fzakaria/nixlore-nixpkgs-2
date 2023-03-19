From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.8.13 -> 0.8.19
Date: Sun, 19 Mar 2023 16:28:39 +0000
Message-ID: <219240.c1475311983@nixpkgs.nixlore.dev>
In-Reply-To: <219240@nixpkgs.nixlore.dev>
References: <219240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219240#issuecomment-1475311983
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest issue: some tests really want to execute in a tty. How do I run them in a pty?
```
OK
Testing LSP...(B
Traceback (most recent call last):
  File "/build/source/./scripts/../test/lsp.py", line 31, in <module>
    tty.setcbreak(sys.stdin.fileno())
  File "/nix/store/0n4y44dnaxafqs7cg625aldrb152x7bx-python3-3.10.10/lib/python3.10/tty.py", line 32, in setcbreak
    mode = tcgetattr(fd)
termios.error: (25, 'Inappropriate ioctl for device')
error: builder for '/nix/store/l74pnb5kla4ivqdarbwahp6q6r0fcacn-solc-0.8.19.drv' failed with exit code 1;
       last 10 log lines:
       > Ran 77 tests in 0.018s
       >
       > OK   
       > Testing LSP...(B
       > Traceback (most recent call last):
       >   File "/build/source/./scripts/../test/lsp.py", line 31, in <module>
       >     tty.setcbreak(sys.stdin.fileno())
       >   File "/nix/store/0n4y44dnaxafqs7cg625aldrb152x7bx-python3-3.10.10/lib/python3.10/tty.py", line 32, in setcbreak
       >     mode = tcgetattr(fd)
       > termios.error: (25, 'Inappropriate ioctl for device')
       For full logs, run 'nix log /nix/store/l74pnb5kla4ivqdarbwahp6q6r0fcacn-solc-0.8.19.drv'.
```
