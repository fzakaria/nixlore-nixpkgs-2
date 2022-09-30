From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sonic-lineup: mark broken
Date: Fri, 30 Sep 2022 23:21:42 +0000
Message-ID: <193787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193787
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sonic-lineup: mark broken
* Fix bzip2 and jack issue.

undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29

![image](https://user-images.githubusercontent.com/5861043/193368595-e2d41f53-63e6-4c8e-91c2-0728cf412492.png)

logs: https://termbin.com/4i5a

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193787
base-commit: 99bcca1e34404869e55bf30dddbb88530a4156c5
