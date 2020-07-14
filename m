From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mod_auth_mellon: update to newer version / fix vulnerabilities
Date: Tue, 14 Jul 2020 10:27:59 +0000
Message-ID: <93102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93102
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[mod_auth_mellon-0.13.1](https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix) has known vulnerabilities which are fixed by newer versions of the package.

- [CVE-2019-3877](https://nvd.nist.gov/vuln/detail/CVE-2019-3877): fixed in [Uninett/mod_auth_mellon@v0.14.2](https://github.com/Uninett/mod_auth_mellon/releases/tag/v0.14.2)
- [CVE-2019-3878](https://nvd.nist.gov/vuln/detail/CVE-2019-3878): fixed in [Uninett/mod_auth_mellon@v0.14.2](https://github.com/Uninett/mod_auth_mellon/releases/tag/v0.14.2)
- [CVE-2019-13038](https://nvd.nist.gov/vuln/detail/CVE-2019-13038): fixed in [latchset/mod_auth_mellon@v0.15.0](https://github.com/latchset/mod_auth_mellon/releases/tag/v0.15.0)

The package should be updated or marked as insecure.

CC @womfoo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93102
