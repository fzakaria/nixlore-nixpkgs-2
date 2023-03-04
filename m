From: "dryya" <dryya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 3.3.1 -> 3.4.1
Date: Sat, 04 Mar 2023 23:33:49 +0000
Message-ID: <208434.c1454922281@nixpkgs.nixlore.dev>
In-Reply-To: <208434@nixpkgs.nixlore.dev>
References: <208434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208434#issuecomment-1454922281
X-GitHub-Login: dryya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 208434` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- blender
- blender-hip
- python310Packages.bpycv

Edit: Blender from this PR is working fine in sway with nvidia on nixos-unstable. However, wayland doesn't seem to be working (or at least I can't find a way to force it - blender always launches with xwayland). I'm not sure if a compile time flag is still needed for wayland or not from skimming the [implementation PR](https://projects.blender.org/blender/blender/issues/90676). I can post some logs or whatever might be helpful if you need any!
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.96, NixOS, 23.05 (Stoat), 23.05.20230228.68196a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/home/genevieve/.cache/nixpkgs-review/pr-208434-5/nixpkgs`
 ```
