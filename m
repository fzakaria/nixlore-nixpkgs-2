From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dejagnu: disable tests on aarch64-darwin
Date: Wed, 11 Jan 2023 01:32:39 +0000
Message-ID: <210058.c1378125332@nixpkgs.nixlore.dev>
In-Reply-To: <210058@nixpkgs.nixlore.dev>
References: <210058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210058#issuecomment-1378125332
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that the regression depends on the system version. The [build failure of Zig](https://hydra.nixos.org/job/nixpkgs/staging-next-22.11/zig.aarch64-darwin) started in late December on that branch, and we all know that Zig 0.9.1 does not build on macOS 13.
