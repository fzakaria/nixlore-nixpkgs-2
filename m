From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: gnome-shell-40.4: 1 advisory [4.3]
Date: Mon, 20 Sep 2021 13:15:34 +0000
Message-ID: <138668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138668
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gnome-shell&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gnome-shell+in%3Apath&type=Code)

* [ ] [CVE-2019-3820](https://nvd.nist.gov/vuln/detail/CVE-2019-3820) CVSSv3=4.3 (nixos-unstable)

## CVE details

### CVE-2019-3820

It was discovered that the gnome-shell lock screen since version 3.15.91 did not properly restrict all contextual actions. An attacker with physical access to a locked workstation could invoke certain keyboard shortcuts, and potentially other actions.

-----
Scanned versions: nixos-unstable: bc9b956714e.

Cc @dasj19
Cc @hedning
Cc @jtojnar
Cc @maxeaubrey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138668
