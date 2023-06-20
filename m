From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gcc12: disable libsanitizer for mips64
Date: Tue, 20 Jun 2023 07:19:05 +0000
Message-ID: <238716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238716
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resubmitting @trofi's 6cec03027a07162b1fe1d5bfd61c98e98eb5c316 from https://github.com/NixOS/nixpkgs/pull/237815 which was the right solution to this problem.

Cc: @trofi @alyssais

###### Things done

- Built on platform(s)
  - [x] mips64el-linux (cross from x86_64-linux)
  - [x] mips64-linux (cross from x86_64-linux)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238716
base-commit: ac7ed741a59d1d30e3589b5e6f8060175f3d8ed5
