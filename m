From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tsduck: disable tests failing in sandbox
Date: Wed, 21 Sep 2022 13:15:15 +0000
Message-ID: <192246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192246
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Network tests succeed outside of sandbox, as they call 'localhost'. Disable to allow building in sandbox.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192246
base-commit: 10ffe1e731eb31482ec90d5b816392d472865a1d
