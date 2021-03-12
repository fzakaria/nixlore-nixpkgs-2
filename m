From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-c-cal, aws-c-io: fix on big sur
Date: Fri, 12 Mar 2021 03:42:51 +0000
Message-ID: <116022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116022
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to use -framework instead of hardcoding the Security library
found by CMake.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116022
base-commit: 143bfeebcd7109fc9c4060a1601009917a2b42ad
