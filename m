From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: jitsi-meet-1.0.5307: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:21:25 +0000
Message-ID: <138676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138676
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=jitsi-meet&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jitsi-meet+in%3Apath&type=Code)

* [ ] [CVE-2021-33506](https://nvd.nist.gov/vuln/detail/CVE-2021-33506) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2021-33506

jitsi-meet-prosody in Jitsi Meet before 2.0.5963-1 does not ensure that restrict_room_creation is set by default. This can allow an attacker to circumvent conference moderation.

-----
Scanned versions: nixos-unstable: bc9b956714e.

Cc @petabyteboy
Cc @ryantm
Cc @yu-re-ka

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138676
