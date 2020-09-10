From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adjust all non-conforming package descriptions
Date: Thu, 10 Sep 2020 18:05:56 +0000
Message-ID: <97685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97685
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a section in `CONTRIBUTING.md` that gives some rules on package descriptions, e.g. do not start with package name, do not end with period. However, a quick grep reveals that a lot of packages have periods at the end, and some even start with the package name. Can we fix this, perhaps with some automation as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97685
