From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Buck versions don't match
Date: Mon, 12 Apr 2021 12:58:18 +0000
Message-ID: <119224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119224
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Buck as installed via nix reports with an older release version than the one listed in its nixpkgs default.nix. My guess is that `buck --version` is probably the correct version. The issue here is that IIRC buck

```
$ nix-shell -p buck                                                                                                                                   :(

[nix-shell:~/goals/fumoko]$ buck --version
buck version v2018.06.25.01.

[nix-shell:~/goals/fumoko]$ which buck
/nix/store/2v2lqldfkzgzvbq1rjzhph2hsk11hy6n-buck-2019.10.17.01/bin/buck
```

**Expected behavior**
`buck --version`'s output should match the version rerefenced in the build file.

**Notify maintainers**

@jgertm @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119224
