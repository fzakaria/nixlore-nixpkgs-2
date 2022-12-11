From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.twisted: 22.8.0 -> 22.10.0
Date: Sun, 11 Dec 2022 09:32:10 +0000
Message-ID: <201130.c1345503087@nixpkgs.nixlore.dev>
In-Reply-To: <201130@nixpkgs.nixlore.dev>
References: <201130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201130#issuecomment-1345503087
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke:
- [ ] `buildbot`  https://hydra.nixos.org/build/200806424
  /cc maintainers: @ryansydnor, @lopsided98.
  Also in 22.11.
- [x] `python3Packages.foolscap` https://hydra.nixos.org/build/200992798
  (no maintainers)  Also in 22.11.
  
It's not nice when security fixes bring incompatible changes (e.g. "deprecations and removals" in these release notes).
