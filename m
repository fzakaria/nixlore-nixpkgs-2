From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: hostapd-2.9: 2 advisories [9.8]
Date: Fri, 18 Feb 2022 15:28:31 +0000
Message-ID: <160659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160659
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=hostapd&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=hostapd+in%3Apath&type=Code)

* [ ] [CVE-2022-23303](https://nvd.nist.gov/vuln/detail/CVE-2022-23303) CVSSv3=9.8 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2022-23304](https://nvd.nist.gov/vuln/detail/CVE-2022-23304) CVSSv3=9.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-23303

The implementations of SAE in hostapd before 2.10 and wpa_supplicant before 2.10 are vulnerable to side channel attacks as a result of cache access patterns. NOTE: this issue exists because of an incomplete fix for CVE-2019-9494.

### CVE-2022-23304

The implementations of EAP-pwd in hostapd before 2.10 and wpa_supplicant before 2.10 are vulnerable to side-channel attacks as a result of cache access patterns. NOTE: this issue exists because of an incomplete fix for CVE-2019-9495.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @mweinelt
Cc @ninjatrappeur
Cc @phreedom

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160659
