From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: cherry-pick fix for CVE-2023-4911 "Looney Tunables"
Date: Tue, 03 Oct 2023 20:09:51 +0000
Message-ID: <258856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258856
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Reported by Qualys.  [Advisory](https://lwn.net/ml/oss-security/20231003175031.GA16924@localhost.localdomain/), which notes that:

> historically, the processing of environment variables such as `LD_PRELOAD`, `LD_AUDIT`, and `LD_LIBRARY_PATH` has been a fertile source of vulnerabilities in the dynamic loader."

- There is a working exploit.

- Upstream fix [commit](https://sourceware.org/git/?p=glibc.git;a=commit;h=1056e5b4c3f2d90ed2b4a55f96add28da2f4c8fa)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64le-linux
  - [x] mips64el-linux
  - [x] aarch64-linux

## See also

- https://github.com/NixOS/nixpkgs/pull/258857

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258856
base-commit: 1a6b49ed47afa18676bcd6e7cd4c0550b847c156
