From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Tue, 03 May 2022 21:31:45 +0000
Message-ID: <171069.c1116679994@nixpkgs.nixlore.dev>
In-Reply-To: <171069@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#issuecomment-1116679994
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/65axsw168xv2mzqxd59gaa7zas9lmlkx-meson-0.62.1.drv' failed with exit code 1; last 10 log lines:
  patching file mesonbuild/dependencies/boost.py
  applying patch /nix/store/7zbyqz1a18s1b0qpvxkrdnqjbdlp7wa3-fix-gtkdoc-when-using-multiple-apple-frameworks.patch
  patching file mesonbuild/modules/gnome.py
  Hunk #1 FAILED at 593.
  Hunk #2 FAILED at 615.
  Hunk #3 FAILED at 642.
  Hunk #4 FAILED at 684.
  Hunk #5 FAILED at 695.
  Hunk #6 FAILED at 1056.
  6 out of 6 hunks FAILED -- saving rejects to file mesonbuild/modules/gnome.py.rej
```
