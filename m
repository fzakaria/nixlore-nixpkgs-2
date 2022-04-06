From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roogle 0.1.4 doesn't exist anymore
Date: Wed, 06 Apr 2022 09:29:06 +0000
Message-ID: <167510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167510
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Neither https://github.com/hkmatsumoto/roogle or https://github.com/roogle-rs/roogle have a tag `1.4.0` :eyes:

hydra seems happy but that's just because it's riding off it's old cached copy that doesn't exist anymore.

I'd raise an issue on the `hkmatsumoto` repo but it doesn't take issues. I'm going to write out some context here and maybe ask on the original `roogle-rs` repo linking here

### Steps To Reproduce
Steps to reproduce the behavior:
1. invalidate the cached source
2. `nix-build -A roogle`
3. Error

![image](https://user-images.githubusercontent.com/9866621/161943315-26896f44-ac18-446b-8583-bb000d719255.png)

### Notify maintainers

@figsoda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167510
