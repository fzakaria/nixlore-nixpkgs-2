From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.91.0 -> 2.92.0
Date: Sat, 03 Apr 2021 13:10:02 +0000
Message-ID: <118389.c812863513@nixpkgs.nixlore.dev>
In-Reply-To: <118389@nixpkgs.nixlore.dev>
References: <118389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118389#issuecomment-812863513
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on macos 10.14

```
builder for '/nix/store/lyx8ybqszizqnwlspd1p9r238llvyz74-blender-2.92.0.drv' failed with exit code 1; last 10 log lines:
  patching sources
  applying patch /nix/store/34qxfshykvm7js636bni6sxpjgssjscn-darwin.patch
  patching file build_files/cmake/platform/platform_apple.cmake
  Hunk #1 succeeded at 77 with fuzz 1 (offset -3 lines).
  Hunk #2 succeeded at 112 (offset 1 line).
  Hunk #3 succeeded at 128 (offset 1 line).
  Hunk #4 succeeded at 169 (offset 1 line).
  Hunk #5 FAILED at 259.
  Hunk #6 succeeded at 444 with fuzz 2 (offset 12 lines).
  1 out of 6 hunks FAILED -- saving rejects to file build_files/cmake/platform/platform_apple.cmake.rej
```
