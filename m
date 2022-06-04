From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kodi's urllib3 might be vulnerable to CVE-2021-33503
Date: Sat, 04 Jun 2022 16:57:32 +0000
Message-ID: <176270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is called `1.26.4+matrix.1`. That seems to be older than `1.26.5` which is the first version with a fix for https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2021-33503.
Can't we use `python3Packages.urllib3`?
cc @aanderse @cpages @edwtjo @minijackson @peterhoeg @sephalon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176270
