From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: ant-1.10.9: 2 advisories [5.5]
Date: Fri, 30 Jul 2021 19:27:03 +0000
Message-ID: <132102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132102
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=ant&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ant+in%3Apath&type=Code)

* [ ] [CVE-2021-36373](https://nvd.nist.gov/vuln/detail/CVE-2021-36373) CVSSv3=5.5 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-36374](https://nvd.nist.gov/vuln/detail/CVE-2021-36374) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-36373

When reading a specially crafted TAR archive an Apache Ant build can be made to allocate large amounts of memory that finally leads to an out of memory error, even for small inputs. This can be used to disrupt builds using Apache Ant. Apache Ant prior to 1.9.16 and 1.10.11 were affected.

### CVE-2021-36374

When reading a specially crafted ZIP archive, or a derived formats, an Apache Ant build can be made to allocate large amounts of memory that leads to an out of memory error, even for small inputs. This can be used to disrupt builds using Apache Ant. Commonly used derived formats from ZIP archives are for instance JAR files and many office files. Apache Ant prior to 1.9.16 and 1.10.11 were affected.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132102
