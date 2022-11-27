From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove wlroots_0_15 (tracking issue)
Date: Sun, 27 Nov 2022 10:33:01 +0000
Message-ID: <203222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203222
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/201453 merged we want to eventually drop `wlroots_0_15`. That'll take at least a couple of months though and we still have `wlroots_0_14` around as well. I'll just open this issue so that we don't forget about it.

The affected packages should switch to the latest wlroots release when possible (usually a new upstream release). There's no hurry but let's use this issue to track the current progress.

Packages:
- TODO (currently all packages that depend on wlroots -> I'll update this when we're getting closer)

Previous issue: #151311

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203222
