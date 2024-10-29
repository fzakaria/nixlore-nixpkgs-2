From: "MartinRamm" <MartinRamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Tue, 29 Oct 2024 19:34:33 +0000
Message-ID: <243026.c2445168017@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-2445168017
X-GitHub-Login: MartinRamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem when upgrading from 23.05 to 24.05 on a Thinkpad P14S Gen 2.

Solved by booting from a live disk and following the instructions of [re-ynd's comment](https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1666838456). I tried skipping step 2 (emptying `/boot`), but it turns out this is required.

I struggled with the correct mount commands and correct parameters to `nixos-enter`, this worked for me: https://gist.github.com/MartinRamm/bb5e60885bb7f0bfc2ce07d1c527fba9
