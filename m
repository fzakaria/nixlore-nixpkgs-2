From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Thu, 09 Feb 2023 21:03:36 +0000
Message-ID: <211321.c1424837813@nixpkgs.nixlore.dev>
In-Reply-To: <211321@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#issuecomment-1424837813
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this out (trying to debug some rust code) and it didn't build for me on aarch64-darwin. I get the following:

```
error: Package ‘lldb-8.0.1’ in /nix/store/i88gp0d1f4g2n3px88pi104xz4n4xr7g-source/pkgs/development/compilers/llvm/8/lldb/default.nix:98 is marked as broken, refusing to evaluate.
```
