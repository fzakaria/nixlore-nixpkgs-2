From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fxload: changed $out/sbin to $out/bin
Date: Thu, 19 Jan 2023 18:00:21 +0000
Message-ID: <211624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211624
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like common practice is to put a $out/sbin symlink to $out/bin. the `fxload` command was not available if only puts on $out/sbin. This will fix it. The real issue I observed was that there was no `/run/current-system/sw/sbin` on `$PATH` but i think there is a fundamental reason why it doesn’t exist hence this patch until i learn more.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211624
base-commit: 3954218cf613eba8e0dcefa9abe337d26bc48fd0
