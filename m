From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wait for ofborg check sets a failed status when pending
Date: Sun, 30 Aug 2020 20:46:21 +0000
Message-ID: <96695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96695
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I've changed this from pending to failure, currently ofborg only sends `check_suite` at the end of eval so a PR that fails early will stay as pending which might be more confusing for contributors.

https://github.com/NixOS/ofborg/pull/527 should allow us to use pending.

_Originally posted by @zowoq in https://github.com/NixOS/nixpkgs/pull/96056#discussion_r475936609_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96695
