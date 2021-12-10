From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghidra: CVE-2021-44228 (Apache Log4j JNDI RCE)
Date: Fri, 10 Dec 2021 23:15:38 +0000
Message-ID: <150153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150153
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest Ghidra release (10.1) fixes CVE-2021-44228 and contains pointers on mitigation.

See [Changelog](https://htmlpreview.github.io/?https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_10.1_build/Ghidra/Configurations/Public_Release/src/global/docs/WhatsNew.html):
> WARNING: There has been a published CVE security vulnerability noted in Ghidra dependencies within two log4j jar files. We strongly encourage anyone using previous versions of Ghidra or a build from source, to remediate this issue by either upgrading to the latest Ghidra 10.1 version, or patching your current version.

I've bumped `master`, hotfixed 21.05 and suggest backporting to 21.11.

Pull requests:
- master: https://github.com/NixOS/nixpkgs/pull/150154
- 21.11: #150154 (backport)
- 21.05: https://github.com/NixOS/nixpkgs/pull/150159

###### Notify maintainers

@ck3d @govanify @mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150153
