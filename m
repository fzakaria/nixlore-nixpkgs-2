From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 2020-03-09 -> 2024-05-13
Date: Thu, 16 Mar 2023 13:14:15 +0000
Message-ID: <221306.c1471933657@nixpkgs.nixlore.dev>
In-Reply-To: <221306@nixpkgs.nixlore.dev>
References: <221306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221306#issuecomment-1471933657
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce the build failure on the current master branch you can run
```
nix build nixpkgs#pkgsCross.riscv64.gn
```
