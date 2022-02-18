From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: mattermost-5.37.5: 2 advisories [6.5]
Date: Fri, 18 Feb 2022 15:34:04 +0000
Message-ID: <160675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160675
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mattermost&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mattermost+in%3Apath&type=Code)

* [ ] [CVE-2021-37864](https://nvd.nist.gov/vuln/detail/CVE-2021-37864) CVSSv3=6.5 (nixos-21.11)
* [ ] [CVE-2021-37865](https://nvd.nist.gov/vuln/detail/CVE-2021-37865) CVSSv3=5.7 (nixos-21.11)

## CVE details

### CVE-2021-37864

Mattermost 6.1 and earlier fails to sufficiently validate permissions while viewing archived channels, which allows authenticated users to view contents of archived channels even when this is denied by system administrators by directly accessing the APIs.

### CVE-2021-37865

Mattermost 6.2 and earlier fails to sufficiently process a specifically crafted GIF file when it is uploaded while drafting a post, which allows authenticated users to cause resource exhaustion while processing the file, resulting in server-side Denial of Service.

-----
Scanned versions: nixos-21.11: 2128d0aa28e.

Cc @fpletz
Cc @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160675
