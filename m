From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] android-ndk: allow -no-pie
Date: Sat, 18 Feb 2023 13:20:23 +0000
Message-ID: <216956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216956
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We add -pie if we don't find -shared in the arguments. However this does not work in the presense of @response files.  We also do not respect -no-pie, and add -pie regardless. This improves the argument parsing, and allows to prevent the forced -pie flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216956
base-commit: 1d1688bb211d4fac99efedf70afc23934b1cbf4b
