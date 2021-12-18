From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages.libcxx: unset _LIBCPP_USE_AVAILABILITY_APPLE
Date: Sat, 18 Dec 2021 03:03:00 +0000
Message-ID: <151151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151151
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix a common regression from #126411
Can go to staging or staging-next depending on how fast this can be reviewed, or whether we have time for a quick darwin stdenv rebuild.
cc #148396

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151151
base-commit: f7775a4c2c9cd5b24890194a4644ae06a4d4fd1c
