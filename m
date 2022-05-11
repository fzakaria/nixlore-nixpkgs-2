From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: zammad-5.1.0: 2 advisories [7.5]
Date: Wed, 11 May 2022 09:40:31 +0000
Message-ID: <172528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172528
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=zammad&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=zammad+in%3Apath&type=Code)

* [ ] [CVE-2022-29700](https://nvd.nist.gov/vuln/detail/CVE-2022-29700) CVSSv3=7.5 (nixos-unstable)
* [ ] [CVE-2022-29701](https://nvd.nist.gov/vuln/detail/CVE-2022-29701) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2022-29700

A lack of password length restriction in Zammad v5.1.0 allows for the creation of extremely long passwords which can cause a Denial of Service (DoS) during password verification.

### CVE-2022-29701

A lack of rate limiting in the 'forgot password' feature of Zammad v5.1.0 allows attackers to send an excessive amount of reset requests for a legitimate user, leading to a possible Denial of Service (DoS) via a large amount of generated e-mail messages.

-----
Scanned versions: nixos-unstable: f419dc5763c.

Cc @Radvendii
Cc @garbas
Cc @n0emis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172528
