From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.11] glibc: 2.33-62 -> 2.33-71
Date: Fri, 21 Jan 2022 01:26:35 +0000
Message-ID: <155866.c1018078212@nixpkgs.nixlore.dev>
In-Reply-To: <155866@nixpkgs.nixlore.dev>
References: <155866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155866#issuecomment-1018078212
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-21.11` appears broken due to some vim plugin at the moment, but cherry-picked back to `release-21.11` I successfully built `glibc` `pkgsCross.aarch64-multiplatform.glibc` on nixos x86_64 and `glibc` on nixos aarch64.
