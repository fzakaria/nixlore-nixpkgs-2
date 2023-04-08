From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] doc/stdenv/meta.chapter.md: explain difference between broken and badPlatforms
Date: Sat, 08 Apr 2023 07:46:04 +0000
Message-ID: <225272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225272
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

There has been a longstanding ambiguity between `broken` and `badPlatforms`, which seem to serve overlapping purposes.

This commit adds to the documentation two examples of constraints which cannot be expressed by `platforms` and `badPlatforms`.

This commit also mentions `NIXPKGS_ALLOW_BROKEN=1` for overriding `broken`.

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225272
base-commit: 9f924c85913c8be25c37b7f54d6322eaa2595b48
