From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: strongswan-5.9.4: 1 advisory [9.1]
Date: Fri, 18 Feb 2022 15:45:28 +0000
Message-ID: <160712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160712
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=strongswan&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=strongswan+in%3Apath&type=Code)

* [ ] [CVE-2021-45079](https://nvd.nist.gov/vuln/detail/CVE-2021-45079) CVSSv3=9.1 (nixos-unstable)

## CVE details

### CVE-2021-45079

In strongSwan before 5.9.5, a malicious responder can send an EAP-Success message too early without actually authenticating the client and (in the case of EAP methods with mutual authentication and EAP-only authentication for IKEv2) even without server authentication.

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160712
