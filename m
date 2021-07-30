From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: brave-1.25.73: 1 advisory [5.9]
Date: Fri, 30 Jul 2021 19:27:10 +0000
Message-ID: <132108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132108
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=brave&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=brave+in%3Apath&type=Code)

* [ ] [CVE-2021-22916](https://nvd.nist.gov/vuln/detail/CVE-2021-22916) CVSSv3=5.9 (nixos-unstable)

## CVE details

### CVE-2021-22916

In Brave Desktop between versions 1.17 and 1.26.60, when adblocking is enabled and a proxy browser extension is installed, the CNAME adblocking feature issues DNS requests that used the system DNS settings instead of the extension's proxy settings, resulting in possible information disclosure.

-----
Scanned versions: nixos-unstable: 1905f5f2e55.

Cc @jefflabonte
Cc @nasirhm
Cc @rht
Cc @uskudnik

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132108
