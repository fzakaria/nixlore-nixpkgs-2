From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aiohttp build is flaky
Date: Wed, 25 Jan 2023 15:13:12 +0000
Message-ID: <212625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212625
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to test https://github.com/NixOS/nixpkgs/pull/212624, the aiohttp build failed twice for me.

It seems there's some flakyness in the tests.

I don't have build logs anymore, but it's the aiohttp that's pulled in by `black` (which is necessary to build VM tests).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212625
