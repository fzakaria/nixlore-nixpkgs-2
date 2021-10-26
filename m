From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: teleport-6.1.3: 3 advisories [9.8]
Date: Tue, 26 Oct 2021 12:44:46 +0000
Message-ID: <143006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143006
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=teleport&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=teleport+in%3Apath&type=Code)

* [ ] [CVE-2021-41393](https://nvd.nist.gov/vuln/detail/CVE-2021-41393) CVSSv3=9.8 (nixos-21.05)
* [ ] [CVE-2021-41395](https://nvd.nist.gov/vuln/detail/CVE-2021-41395) CVSSv3=6.5 (nixos-21.05)
* [ ] [CVE-2021-41394](https://nvd.nist.gov/vuln/detail/CVE-2021-41394) CVSSv3=5.3 (nixos-21.05)

## CVE details

### CVE-2021-41393

Teleport before 4.4.11, 5.x before 5.2.4, 6.x before 6.2.12, and 7.x before 7.1.1 allows forgery of SSH host certificates in some situations.

### CVE-2021-41395

Teleport before 6.2.12 and 7.x before 7.1.1 allows attackers to control a database connection string, in some situations, via a crafted database name or username.

### CVE-2021-41394

Teleport before 4.4.11, 5.x before 5.2.4, 6.x before 6.2.12, and 7.x before 7.1.1 allows alteration of build artifacts in some situations.

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @freezeboy
Cc @kalbasit
Cc @sigma
Cc @tomberek

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143006
