From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: tcpreplay-4.3.4: 2 advisories [5.5]
Date: Fri, 18 Feb 2022 15:45:30 +0000
Message-ID: <160713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160713
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=tcpreplay&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tcpreplay+in%3Apath&type=Code)

* [ ] [CVE-2021-45386](https://nvd.nist.gov/vuln/detail/CVE-2021-45386) CVSSv3=5.5 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-45387](https://nvd.nist.gov/vuln/detail/CVE-2021-45387) CVSSv3=5.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-45386

tcpreplay 4.3.4 has a Reachable Assertion in add_tree_ipv6() at tree.c

### CVE-2021-45387

tcpreplay 4.3.4 has a Reachable Assertion in add_tree_ipv4() at tree.c.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @proteansec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160713
