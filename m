From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librewolf should support pgo
Date: Sun, 03 Apr 2022 18:56:24 +0000
Message-ID: <167065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167065
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profile guided optimization was added for Firefox in #164646. It's disabled for Librewolf because it hung during the profiling step.

I ran some tests to see what was causing this. If `remove-internal-plugin-certs.patch` is omitted, the hang doesn't happen. Not sure why.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167065
