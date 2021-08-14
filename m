From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: openexr-2.5.7: 5 advisories [8.8]
Date: Sat, 14 Aug 2021 10:41:18 +0000
Message-ID: <133967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133967
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=openexr&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openexr+in%3Apath&type=Code)

* [ ] [CVE-2021-23169](https://nvd.nist.gov/vuln/detail/CVE-2021-23169) CVSSv3=8.8 (nixos-unstable)
* [ ] [CVE-2021-3598](https://nvd.nist.gov/vuln/detail/CVE-2021-3598) CVSSv3=5.5 (nixos-unstable)
* [ ] [CVE-2021-23215](https://nvd.nist.gov/vuln/detail/CVE-2021-23215) CVSSv3=5.5 (nixos-unstable)
* [ ] [CVE-2021-26260](https://nvd.nist.gov/vuln/detail/CVE-2021-26260) CVSSv3=5.5 (nixos-unstable)
* [ ] [CVE-2021-26945](https://nvd.nist.gov/vuln/detail/CVE-2021-26945) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2021-23169

A heap-buffer overflow was found in the copyIntoFrameBuffer function of OpenEXR in versions before 3.0.1. An attacker could use this flaw to execute arbitrary code with the permissions of the user running the application compiled against OpenEXR.

### CVE-2021-3598

There's a flaw in OpenEXR's ImfDeepScanLineInputFile functionality in versions prior to 3.0.5. An attacker who is able to submit a crafted file to an application linked with OpenEXR could cause an out-of-bounds read. The greatest risk from this flaw is to application availability.

### CVE-2021-23215

An integer overflow leading to a heap-buffer overflow was found in the DwaCompressor of OpenEXR in versions before 3.0.1. An attacker could use this flaw to crash an application compiled with OpenEXR.

### CVE-2021-26260

An integer overflow leading to a heap-buffer overflow was found in the DwaCompressor of OpenEXR in versions before 3.0.1. An attacker could use this flaw to crash an application compiled with OpenEXR. This is a different flaw from CVE-2021-23215.

### CVE-2021-26945

An integer overflow leading to a heap-buffer overflow was found in OpenEXR in versions before 3.0.1. An attacker could use this flaw to crash an application compiled with OpenEXR.

-----
Scanned versions: nixos-unstable: 4138cbd913f.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133967
