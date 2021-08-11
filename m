From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmidi: 217 -> 234
Date: Wed, 11 Aug 2021 22:12:32 +0000
Message-ID: <133485.c897196099@nixpkgs.nixlore.dev>
In-Reply-To: <133485@nixpkgs.nixlore.dev>
References: <133485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133485#issuecomment-897196099
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/8f0737fwyva2a9p9nfg7zzg6nxl3gsfl-portmidi-234.drv' failed with exit code 1; last 10 log lines:
  patching file CMakeLists.txt
  patching file pm_common/CMakeLists.txt
  patching file pm_dylib/CMakeLists.txt
  patching file pm_java/CMakeLists.txt
  applying patch /nix/store/vw57rc6il3gnszrmb9j2gapkl5f3jg8c-remove-darwin-variables.diff
  patching file CMakeLists.txt
  patching file pm_common/CMakeLists.txt
  Hunk #1 FAILED at 22.
  1 out of 2 hunks FAILED -- saving rejects to file pm_common/CMakeLists.txt.rej
  patching file pm_dylib/CMakeLists.txt
```
