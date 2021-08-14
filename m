From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: tuxguitar-1.5.4: 1 advisory [7.5]
Date: Sat, 14 Aug 2021 10:46:58 +0000
Message-ID: <133979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133979
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=tuxguitar&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tuxguitar+in%3Apath&type=Code)

* [ ] [CVE-2020-14940](https://nvd.nist.gov/vuln/detail/CVE-2020-14940) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2020-14940

An issue was discovered in io/gpx/GPXDocumentReader.java in TuxGuitar 1.5.4. It uses misconfigured XML parsers, leading to XXE while loading GP6 (.gpx) and GP7 (.gp) tablature files.

-----
Scanned versions: nixos-unstable: 4138cbd913f.

Cc @ardumont

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133979
