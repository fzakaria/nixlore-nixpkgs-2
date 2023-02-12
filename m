From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] gnutls: patch CVE-2023-0361
Date: Sun, 12 Feb 2023 01:19:51 +0000
Message-ID: <215790.r1294642292@nixpkgs.nixlore.dev>
In-Reply-To: <215790@nixpkgs.nixlore.dev>
References: <215790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215790#pullrequestreview-1294642292
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch LGTM.

Built `passthru.tests` from #215868 successfully on macos 10.15 & nixos x86_64, along with `pkgsStatic`, `pkgsMusl` & `pkgsCross.aarch64-multiplatform` variants. Package builds on aarch64-linux (emulated).

(cherry-picked to master for testing)

Reviewed-by: risicle <risicle@users.noreply.github.com>
