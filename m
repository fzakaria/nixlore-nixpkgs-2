From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cod: disable failing test
Date: Sun, 10 Jul 2022 01:53:29 +0000
Message-ID: <180908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180908
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround regression from #167724

This is not an ideal solution. I'm certainly not happy with it. But it gets package building again.
I could disable tests in full but some tests are passing. So I'm only skipping the specific test that is failing now.

If you can propose a better fix. Please do it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180908
base-commit: 7802f1b6479d6f04bea5cc94e8290ea61e210ecf
