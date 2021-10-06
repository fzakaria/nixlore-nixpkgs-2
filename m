From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level/release-r.nix: init Hydra job set for rPackages
Date: Wed, 06 Oct 2021 11:17:00 +0000
Message-ID: <140747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140747
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested in #138210, this establishes a Hydra job set for the rPackages tree. Remaining todos:

1. create a branch nixpkgs/r-updates from master
2. reconfigure Hydra to use this jobset and point at nixpkgs/r-updates

Not sure who to ping for Hydra config?

@domenkozar @sternenseemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140747
base-commit: 234ca69edd1fae56f31be77632c4caa9fe46daa8
