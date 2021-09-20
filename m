From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: live555-2019.11.22: 3 advisories [7.5]
Date: Mon, 20 Sep 2021 13:21:35 +0000
Message-ID: <138686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138686
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=live555&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=live555+in%3Apath&type=Code)

* [ ] [CVE-2021-38380](https://nvd.nist.gov/vuln/detail/CVE-2021-38380) CVSSv3=7.5 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-38381](https://nvd.nist.gov/vuln/detail/CVE-2021-38381) CVSSv3=6.5 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-38382](https://nvd.nist.gov/vuln/detail/CVE-2021-38382) CVSSv3=6.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-38380

Live555 through 1.08 mishandles huge requests for the same MP3 stream, leading to recursion and s stack-based buffer over-read. An attacker can leverage this to launch a DoS attack.

### CVE-2021-38381

Live555 through 1.08 does not handle MPEG-1 or 2 files properly. Sending two successive RTSP SETUP commands for the same track causes a Use-After-Free and daemon crash.

### CVE-2021-38382

Live555 through 1.08 does not handle Matroska and Ogg files properly. Sending two successive RTSP SETUP commands for the same track causes a Use-After-Free and daemon crash.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138686
