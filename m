From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: build from source
Date: Mon, 11 Sep 2023 12:22:27 +0000
Message-ID: <254423.c1713771818@nixpkgs.nixlore.dev>
In-Reply-To: <254423@nixpkgs.nixlore.dev>
References: <254423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254423#issuecomment-1713771818
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have uploaded some binaries to my binary cache:

`nix build github:yu-re-ka/nixpkgs/electron2#electron_25 --extra-substituters https://cache.cyberchaos.dev/musl --extra-trusted-public-keys musl:6lUuur6Gv7UwNit/ywRRUl+lElUnLmUJEgUTZLGCI2s=` (x86_64-linux, aarch64-linux)
`nix build github:yu-re-ka/nixpkgs/electron2#electron_26 --extra-substituters https://cache.cyberchaos.dev/musl --extra-trusted-public-keys musl:6lUuur6Gv7UwNit/ywRRUl+lElUnLmUJEgUTZLGCI2s=` (x86_64-linux, aarch64-linux)
`nix build github:yu-re-ka/nixpkgs/electron2#electron-source.electron_27 --extra-substituters https://cache.cyberchaos.dev/musl --extra-trusted-public-keys musl:6lUuur6Gv7UwNit/ywRRUl+lElUnLmUJEgUTZLGCI2s=` (x86_64-linux)
