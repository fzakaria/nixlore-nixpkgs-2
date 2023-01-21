From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.scipy: schedule as big-parallel on Hydra
Date: Sat, 21 Jan 2023 08:58:12 +0000
Message-ID: <211890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 9503adb666001 the tests can take many hours or even time out: https://hydra.nixos.org/job/nixpkgs/staging-next/python310Packages.scipy.x86_64-linux#tabs-charts That's because without big-parallel we use --cores 2; I just hope that with big-parallel it won't be exploding like described around the 9503adb666001 commit.

(The usual checklist doesn't apply.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211890
base-commit: 658c788bc7de1036ad873e8f014d6acd04cb451c
