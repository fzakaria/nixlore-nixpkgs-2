From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: usbguard-1.0.0: 1 advisory [7.8]
Date: Thu, 31 Mar 2022 20:12:39 +0000
Message-ID: <166701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166701
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=usbguard&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=usbguard+in%3Apath&type=Code)

* [ ] [CVE-2019-25058](https://nvd.nist.gov/vuln/detail/CVE-2019-25058) CVSSv3=7.8 (nixos-21.11)

## CVE details

### CVE-2019-25058

An issue was discovered in USBGuard before 1.1.0. On systems with the usbguard-dbus daemon running, an unprivileged user could make USBGuard allow all USB devices to be connected in the future.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @tnias

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166701
