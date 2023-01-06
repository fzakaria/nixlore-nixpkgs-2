From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: apply patch for CVE-2022-0529 and CVE-2022-0530
Date: Fri, 06 Jan 2023 23:27:29 +0000
Message-ID: <209367.c1374252293@nixpkgs.nixlore.dev>
In-Reply-To: <209367@nixpkgs.nixlore.dev>
References: <209367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209367#issuecomment-1374252293
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hard to pick a specific test target for this, but did successfully build `unzip` on macos 10.15, nixos x86_64 (inc `pkgsStatic`, `pkgsMusl` & `pkgsCross.aarch64-multiplatform` variants) and aarch64-linux (inc `pkgsStatic`, `pkgsMusl` & `pkgsCross.riscv64` variants)

(cherry-picked to nixpkgs-unstable for speed)
