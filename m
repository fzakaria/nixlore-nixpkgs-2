From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Backport Mesa 21.1.x to 21.05
Date: Fri, 23 Jul 2021 08:23:50 +0000
Message-ID: <130786.c885481769@nixpkgs.nixlore.dev>
In-Reply-To: <130786@nixpkgs.nixlore.dev>
References: <130786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130786#issuecomment-885481769
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question... I'd be fine with it either way but would probably leave it on LLVM 11 for now (e.g. in case we forgot to backport some fixes (cross-compilation, etc.) for LLVM 12 to nixos-stable but it also has a bit of a drawback as we didn't test that combination (mesa+llvm_11) on nixos-unstable).
