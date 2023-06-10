From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dtc: fix cross
Date: Sat, 10 Jun 2023 19:49:46 +0000
Message-ID: <237100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237100
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Cross compilation of dtc was broken by the build system change in 280160bd1d911ff4ccc7acfa493aff0362544700.

Currently dtc's configury fails for cross builds unless you disable the tests at configurePhase-time.  Simply not running the test target is insufficient.

###### Things done

- Built on platform(s)
  - [x] aarch64-linux (cross from `x86_64-linux`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237100
base-commit: a12a82e90bcbff3f6fa72fc4e708d850da7e5e8b
