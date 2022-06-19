From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.05] liblouis: apply patch for CVE-2022-26981
Date: Sun, 19 Jun 2022 12:02:32 +0000
Message-ID: <178230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178230
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2022-26981

Refs:
https://github.com/liblouis/liblouis/pull/1185
https://github.com/advisories/GHSA-xrp8-mw8v-p6mq
https://nvd.nist.gov/vuln/detail/CVE-2022-26981

###### Things done

- [x] Built on x86_64-linux
- [x] Tested that the reproducer works
- [ ] TODO: verify that this really fixes the issue, since it didn't actually crash before the patch 
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178230
base-commit: 3b0a83ac96ea540a857197e5d7f933ffda909a16
