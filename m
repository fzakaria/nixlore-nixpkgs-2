From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] onionshare: mark as vulnerable to CVE-2021-41867, CVE-2021-41868
Date: Wed, 06 Oct 2021 17:36:43 +0000
Message-ID: <140785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140785
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2021-41868
https://nvd.nist.gov/vuln/detail/CVE-2021-41867

See discussion in #140661.

Bumping to a fixed version would require bumping tor, and patching doesn't appear simple.

Of course the other alternative would be to embed a copy of tor 0.4.6.x from master just for this package ;)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140785
base-commit: 36a05ec28e46d610aab8d05e56e4442c5866b8c7
