From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: apply patch for CVE-2022-48281
Date: Tue, 31 Jan 2023 00:21:08 +0000
Message-ID: <213647.r1276221328@nixpkgs.nixlore.dev>
In-Reply-To: <213647@nixpkgs.nixlore.dev>
References: <213647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213647#pullrequestreview-1276221328
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`passthru.tests` builds successfully, macos 10.15 & nixos x86_64. `pkgsStatic` & `pkgsCross.aarch64-multiplatform` variants build successfully. Personally tested the issue's PoC is fixed by this patch.

(cherry-picked to master for testing)

Reviewed-by: risicle <risicle@users.noreply.github.com>
