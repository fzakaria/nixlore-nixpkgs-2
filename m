From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Sat, 03 Sep 2022 11:00:19 +0000
Message-ID: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The broken flag was added as a part of a large batch of changes in cd3c25616d603598d32430e30ae676f93959f6bd. No root cause was identified there, and as the upstream maintainer of SILE I don't know what the issue would be. We've since gotten an inquiry about it upstream so I'm trying to figure out what the deal is.

This is an attempt to remove the flag, starting by just dropping it and seeing what CI has to say about the matter.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189582
base-commit: ba1e6e5f8c12193e1ebbe9aa84e993b8f2de3bd3
