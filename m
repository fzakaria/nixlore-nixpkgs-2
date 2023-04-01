From: "mentallyinspired" <mentallyinspired@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] svtplay-dl: 4.14 -> 4.20
Date: Sat, 01 Apr 2023 11:02:00 +0000
Message-ID: <224195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224195
X-GitHub-Login: mentallyinspired
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed version number and sha256.

###### Description of changes
4.14 will not work with svt.se as they have implemented changes, 4.20 solves the problem.
Changelog: https://svtplay-dl.se/archive/

Release note for 4.20 is as follows:
- tv4: it should work again.
- svt: it should work again.
- urplay: they added 1080p video.
- svtplay: when we cant find any season number for a series, use the year instead.
- subtitles: some videos on svtplay have encrypted substitles. it should work now.
- utils.http: increase number of headers
- Update user-agent to something newer
- svtplay: improve detection of episode number
- stream.resolution: using config the value is int


###### Things done

- Built on platform(s)
  - [x] x86_64-linux

- [x] Tested, as applicable:
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev 
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224195
base-commit: 7449971a3ecf857b4a554cf79b1d9dcc1a4647d8
