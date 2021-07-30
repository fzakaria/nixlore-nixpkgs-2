From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: jitsi-meet-1.0.5056: 1 advisory [7.5]
Date: Fri, 30 Jul 2021 19:34:04 +0000
Message-ID: <132134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132134
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=jitsi-meet&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jitsi-meet+in%3Apath&type=Code)

* [x] [CVE-2021-33506](https://nvd.nist.gov/vuln/detail/CVE-2021-33506) CVSSv3=7.5 (nixos-21.05)

## CVE details

### CVE-2021-33506

jitsi-meet-prosody in Jitsi Meet before 2.0.5963-1 does not ensure that restrict_room_creation is set by default. This can allow an attacker to circumvent conference moderation.

-----
Scanned versions: nixos-21.05: 2262d7863a6.

Cc @mmilata
Cc @petabyteboy
Cc @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132134
