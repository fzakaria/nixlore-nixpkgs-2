From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: hide for yet unsupported platforms
Date: Sun, 08 Oct 2023 17:36:13 +0000
Message-ID: <259786.c1752113727@nixpkgs.nixlore.dev>
In-Reply-To: <259786@nixpkgs.nixlore.dev>
References: <259786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259786#issuecomment-1752113727
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the platforms to linux or more specifically the supported systems should work

https://github.com/NixOS/nixpkgs/blob/42e11c898ab9a06304b5177fa82bef5399748bf0/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix#L87

Currently they're marked unix
