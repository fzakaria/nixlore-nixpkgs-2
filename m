From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: faad2-2.10.0: 5 advisories [7.8]
Date: Tue, 26 Oct 2021 11:56:32 +0000
Message-ID: <142964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142964
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=faad2&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=faad2+in%3Apath&type=Code)

* [ ] [CVE-2021-32273](https://nvd.nist.gov/vuln/detail/CVE-2021-32273) CVSSv3=7.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-32274](https://nvd.nist.gov/vuln/detail/CVE-2021-32274) CVSSv3=7.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-32277](https://nvd.nist.gov/vuln/detail/CVE-2021-32277) CVSSv3=7.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-32278](https://nvd.nist.gov/vuln/detail/CVE-2021-32278) CVSSv3=7.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-32276](https://nvd.nist.gov/vuln/detail/CVE-2021-32276) CVSSv3=5.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-32273

An issue was discovered in faad2 through 2.10.0. A stack-buffer-overflow exists in the function ftypin located in mp4read.c. It allows an attacker to cause Code Execution.

### CVE-2021-32274

An issue was discovered in faad2 through 2.10.0. A heap-buffer-overflow exists in the function sbr_qmf_synthesis_64 located in sbr_qmf.c. It allows an attacker to cause code Execution.

### CVE-2021-32277

An issue was discovered in faad2 through 2.10.0. A heap-buffer-overflow exists in the function sbr_qmf_analysis_32 located in sbr_qmf.c. It allows an attacker to cause code Execution.

### CVE-2021-32278

An issue was discovered in faad2 through 2.10.0. A heap-buffer-overflow exists in the function lt_prediction located in lt_predict.c. It allows an attacker to cause code Execution.

### CVE-2021-32276

An issue was discovered in faad2 through 2.10.0. A NULL pointer dereference exists in the function get_sample() located in output.c. It allows an attacker to cause Denial of Service.

-----
Scanned versions: nixos-21.05: 3b1789322fc; nixos-unstable: 34ad3ffe08a.

Cc @codyopel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142964
