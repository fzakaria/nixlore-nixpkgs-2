From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] htmldoc: 1.9.15 -> 1.9.16
Date: Sun, 22 May 2022 15:58:05 +0000
Message-ID: <174007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174007
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Security update (#172495, https://nvd.nist.gov/vuln/detail/CVE-2022-28085)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. 
- [x] Tested basic functionality of all binary files (`htmldoc --version` works)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

nixpkgs-review:
```
1 package built:
htmldoc
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174007
base-commit: 3e7f627268fe561b8383a57d09deec1219c3db89
