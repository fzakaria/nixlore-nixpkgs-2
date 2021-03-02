From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: Optionally build with libxcrypt
Date: Tue, 02 Mar 2021 16:22:42 +0000
Message-ID: <114794.c789030499@nixpkgs.nixlore.dev>
In-Reply-To: <114794@nixpkgs.nixlore.dev>
References: <114794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114794#issuecomment-789030499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [x]  Builds via `nix-review` (no changes) & manually with `withLibxcrypt ? true`.

Tested using ``nix-build -E "with import ./. {}; pkgsCross.aarch64-multiplatform.linux-pam.override { withLibxcrypt = true; }"`` and builds fine.
