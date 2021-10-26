From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: jitsi-meet-1.0.5415: 1 advisory [6.1]
Date: Tue, 26 Oct 2021 12:03:34 +0000
Message-ID: <142979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142979
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=jitsi-meet&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jitsi-meet+in%3Apath&type=Code)

* [ ] [CVE-2021-39205](https://nvd.nist.gov/vuln/detail/CVE-2021-39205) CVSSv3=6.1 (nixos-unstable)

## CVE details

### CVE-2021-39205

Jitsi Meet is an open source video conferencing application. Versions prior to 2.0.6173 are vulnerable to client-side cross-site scripting via injecting properties into JSON objects that were not properly escaped. There are no known incidents related to this vulnerability being exploited in the wild. This issue is fixed in Jitsi Meet version 2.0.6173. There are no known workarounds aside from upgrading.

-----
Scanned versions: nixos-unstable: 34ad3ffe08a.

Cc @petabyteboy
Cc @ryantm
Cc @yu-re-ka

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142979
