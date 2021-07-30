From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: commons-compress-1.20: 4 advisories [7.5]
Date: Fri, 30 Jul 2021 19:27:11 +0000
Message-ID: <132109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132109
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=commons-compress&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=commons-compress+in%3Apath&type=Code)

* [ ] [CVE-2021-35515](https://nvd.nist.gov/vuln/detail/CVE-2021-35515) CVSSv3=7.5 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-35516](https://nvd.nist.gov/vuln/detail/CVE-2021-35516) CVSSv3=7.5 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-35517](https://nvd.nist.gov/vuln/detail/CVE-2021-35517) CVSSv3=7.5 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-36090](https://nvd.nist.gov/vuln/detail/CVE-2021-36090) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-35515

When reading a specially crafted 7Z archive, the construction of the list of codecs that decompress an entry can result in an infinite loop. This could be used to mount a denial of service attack against services that use Compress' sevenz package.

### CVE-2021-35516

When reading a specially crafted 7Z archive, Compress can be made to allocate large amounts of memory that finally leads to an out of memory error even for very small inputs. This could be used to mount a denial of service attack against services that use Compress' sevenz package.

### CVE-2021-35517

When reading a specially crafted TAR archive, Compress can be made to allocate large amounts of memory that finally leads to an out of memory error even for very small inputs. This could be used to mount a denial of service attack against services that use Compress' tar package.

### CVE-2021-36090

When reading a specially crafted ZIP archive, Compress can be made to allocate large amounts of memory that finally leads to an out of memory error even for very small inputs. This could be used to mount a denial of service attack against services that use Compress' zip package.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132109
