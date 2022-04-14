From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: deno-1.19.1: 1 advisory [10.0]
Date: Thu, 14 Apr 2022 18:07:53 +0000
Message-ID: <168661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168661
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=deno&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=deno+in%3Apath&type=Code)

* [ ] [CVE-2022-24783](https://nvd.nist.gov/vuln/detail/CVE-2022-24783) CVSSv3=10.0 (nixos-unstable)

## CVE details

### CVE-2022-24783

Deno is a runtime for JavaScript and TypeScript. The versions of Deno between release 1.18.0 and 1.20.2 (inclusive) are vulnerable to an attack where a malicious actor controlling the code executed in a Deno runtime could bypass all permission checks and execute arbitrary shell code. This vulnerability does not affect users of Deno Deploy. The vulnerability has been patched in Deno 1.20.3. There is no workaround. All users are recommended to upgrade to 1.20.3 immediately.

-----
Scanned versions: nixos-unstable: ff9efb0724d.

Cc @06kellyjac

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168661
