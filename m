From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sun, 23 Jan 2022 14:22:02 +0000
Message-ID: <155851.c1019495886@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1019495886
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be precise, this is what happens:
1. webkitgtk-2.34.4
```
** (nyxt:1097805): ERROR **: 15:18:18.273: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
<WARN> [15:18:18] Warning: Error on GTK thread: The value
  :INVALID-CODE-OBJECT-AT-PC
is not of type
  FUNCTION

** (process:1097805): ERROR (recursed) **: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.fatal error encountered in SBCL pid 1097805 tid 1097819:
SIGABRT received.

   0: fp=0x2 pc=0x7fbbf4f08baa Foreign function gsignal
```
2. webkitgtk-2.32.3
```

** (nyxt:1097629): WARNING **: 15:18:03.123: GApplication is required for xdg-desktop-portal access in the WebKit sandbox. Actions that require xdg-desktop-portal will be broken.

** (nyxt:1097629): WARNING **: 15:18:03.141: GApplication is required for xdg-desktop-portal access in the WebKit sandbox. Actions that require xdg-desktop-portal will be broken.
```
