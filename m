From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: redmine-4.2.1: 1 advisory [7.5]
Date: Sat, 14 Aug 2021 10:46:54 +0000
Message-ID: <133975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133975
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=redmine&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=redmine+in%3Apath&type=Code)

* [ ] [CVE-2021-37156](https://nvd.nist.gov/vuln/detail/CVE-2021-37156) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-37156

Redmine 4.2.0 and 4.2.1 allow existing user sessions to continue upon enabling two-factor authentication for the user's account, but the intended behavior is for those sessions to be terminated.

-----
Scanned versions: nixos-21.05: ad6e733d633; nixos-unstable: 4138cbd913f.

Cc @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133975
