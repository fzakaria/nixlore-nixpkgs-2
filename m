From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: haproxy-2.3.18: 1 advisory [7.5]
Date: Wed, 11 May 2022 09:24:00 +0000
Message-ID: <172493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172493
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=haproxy&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=haproxy+in%3Apath&type=Code)

* [ ] [CVE-2022-0711](https://nvd.nist.gov/vuln/detail/CVE-2022-0711) CVSSv3=7.5 (nixos-21.11)

## CVE details

### CVE-2022-0711

A flaw was found in the way HAProxy processed HTTP responses containing the "Set-Cookie2" header. This flaw could allow an attacker to send crafted HTTP response packets which lead to an infinite loop, eventually resulting in a denial of service condition. The highest threat from this vulnerability is availability.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172493
