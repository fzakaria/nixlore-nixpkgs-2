From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lima-bin: init binary derivation at 0.14.2
Date: Thu, 05 Jan 2023 15:24:01 +0000
Message-ID: <209171.c1372359495@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171#issuecomment-1372359495
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should colima be updated to depend on lima-bin? [It currently pulls `lima`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/colima/default.nix#L44), which doesn't support `vz`.

Probably only on `aarch64-darwin` and `x86_64-darwin`, though. There's no reason for Linux users to prefer the binary version of `lima`.
