From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go-Ethereum CVE-2021-42219
Date: Thu, 17 Mar 2022 21:31:27 +0000
Message-ID: <164640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164640
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Go-Ethereum v1.10.9 was discovered to contain an issue which allows attackers to cause a denial of service (DoS) via sending an excessive amount of messages to a node. This is caused by missing memory in the component /ethash/algorithm.go.

https://nvd.nist.gov/vuln/detail/CVE-2021-42219

Needs to be fixed on master and release-21.11.

@adisbladis @lionello @RaghavSood

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164640
