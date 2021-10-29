From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update Chromium
Date: Fri, 29 Oct 2021 17:54:34 +0000
Message-ID: <143707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143707
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- chromium: 95.0.4638.54 -> 95.0.4638.69

https://chromereleases.googleblog.com/2021/10/stable-channel-update-for-desktop_28.html

This update includes 8 security fixes. Google is aware that exploits for
CVE-2021-38000 and CVE-2021-38003 exist in the wild.

CVEs:
CVE-2021-37997 CVE-2021-37998 CVE-2021-37999 CVE-2021-38000
CVE-2021-38001 CVE-2021-38002 CVE-2021-38003

- chromiumBeta: 96.0.4664.18 -> 96.0.4664.27
- chromiumDev: 97.0.4676.0 -> 97.0.4682.3
- ungoogled-chromium: 95.0.4638.54 -> 95.0.4638.69

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143707
base-commit: 7b77cca268d1c0de2c22c13baf19654a47abe562
