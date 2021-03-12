From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-sdk-cpp: propagate Security framework
Date: Fri, 12 Mar 2021 20:51:31 +0000
Message-ID: <116099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116099
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to propagate the Security framework to avoid getting

ld: file not found: /System/Library/Frameworks/Security.framework/Versions/A/Security for architecture x86_64

on linking aws-sdk-cpp libraries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116099
base-commit: e5deabe68b7f85467d2f8519efe1daabbd9a86b5
