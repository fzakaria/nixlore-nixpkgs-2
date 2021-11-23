From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Documentation improvements for the CMake infrastructure
Date: Tue, 23 Nov 2021 12:41:27 +0000
Message-ID: <147119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147119
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fix a couple typos
* Capitalize CMake, Ninja, and Make when used as project names
* Clarify that CMAKE_ environment variable setting cannot be disabled
* Explain why it is sufficient to override configurePhase
* Explain how Ninja comes into play in a CMake project
* Note the interaction between the Ninja and CMake setup hooks for disabling
  purposes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147119
base-commit: 62bec695652cf60a6d3de96075b7b33413d6ec99
