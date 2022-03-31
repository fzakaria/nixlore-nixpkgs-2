From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: tcpreplay-4.4.1: 5 advisories [7.8]
Date: Thu, 31 Mar 2022 20:12:28 +0000
Message-ID: <166695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166695
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=tcpreplay&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tcpreplay+in%3Apath&type=Code)

* [ ] [CVE-2022-27940](https://nvd.nist.gov/vuln/detail/CVE-2022-27940) CVSSv3=7.8 (nixos-unstable)
* [ ] [CVE-2022-27941](https://nvd.nist.gov/vuln/detail/CVE-2022-27941) CVSSv3=7.8 (nixos-unstable)
* [ ] [CVE-2022-27942](https://nvd.nist.gov/vuln/detail/CVE-2022-27942) CVSSv3=7.8 (nixos-unstable)
* [ ] [CVE-2022-25484](https://nvd.nist.gov/vuln/detail/CVE-2022-25484) CVSSv3=5.5 (nixos-unstable)
* [ ] [CVE-2022-27939](https://nvd.nist.gov/vuln/detail/CVE-2022-27939) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2022-27940

tcprewrite in Tcpreplay 4.4.1 has a heap-based buffer over-read in get_ipv6_next in common/get.c.

### CVE-2022-27941

tcprewrite in Tcpreplay 4.4.1 has a heap-based buffer over-read in get_l2len_protocol in common/get.c.

### CVE-2022-27942

tcpprep in Tcpreplay 4.4.1 has a heap-based buffer over-read in parse_mpls in common/get.c.

### CVE-2022-25484

tcpprep v4.4.1 has a reachable assertion (assert(l2len > 0)) in packet2tree() at tree.c in tcpprep v4.4.1.

### CVE-2022-27939

tcprewrite in Tcpreplay 4.4.1 has a reachable assertion in get_layer4_v6 in common/get.c.

-----
Scanned versions: nixos-unstable: 710fed5a248.

Cc @proteansec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166695
