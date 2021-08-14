From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: mosquitto-2.0.11: 1 advisory [7.5]
Date: Sat, 14 Aug 2021 10:41:16 +0000
Message-ID: <133965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133965
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mosquitto&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mosquitto+in%3Apath&type=Code)

* [ ] [CVE-2021-34432](https://nvd.nist.gov/vuln/detail/CVE-2021-34432) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2021-34432

In Eclipse Mosquitto versions 2.07 and earlier, the server will crash if the client tries to send a PUBLISH packet with topic length = 0.

-----
Scanned versions: nixos-unstable: 4138cbd913f.

Cc @peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133965
