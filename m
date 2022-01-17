From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: openexr-3.1.3: 1 advisory [5.5]
Date: Mon, 17 Jan 2022 10:23:25 +0000
Message-ID: <155341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155341
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=openexr&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openexr+in%3Apath&type=Code)

* [ ] [CVE-2021-45942](https://nvd.nist.gov/vuln/detail/CVE-2021-45942) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2021-45942

OpenEXR 3.1.0 through 3.1.3 has a heap-based buffer overflow in Imf_3_1::LineCompositeTask::execute (called from IlmThread_3_1::NullThreadPoolProvider::addTask and IlmThread_3_1::ThreadPool::addGlobalTask). NOTE: db217f2 may be inapplicable.

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @paperdigits

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155341
