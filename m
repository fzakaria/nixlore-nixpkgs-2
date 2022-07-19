From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rainloop-{community,standard}: CVE-2022-29360
Date: Tue, 19 Jul 2022 18:31:26 +0000
Message-ID: <182122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182122
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-29360
* https://www.ddosi.org/cve-2022-29360/

via https://github.com/RainLoop/rainloop-webmail/issues/2180

_In short:_ rainloop, a php-based webmail client, features a trivially exploitable stored xss vulnerability.

Upstream is unresponsive, and seem to have ceased development.

This page explains how the XSS works and **proposes an unofficial patch**:
https://blog.sonarsource.com/rainloop-emails-at-risk-due-to-code-flaw/

Example of an other distro applying this very patch:
https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=263749

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182122
