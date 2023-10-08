From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs
Date: Sun, 08 Oct 2023 15:25:54 +0000
Message-ID: <259725.c1752062119@nixpkgs.nixlore.dev>
In-Reply-To: <259725@nixpkgs.nixlore.dev>
References: <259725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259725#issuecomment-1752062119
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The default install contains too many binaries and libraries from LLVM. I am trying multiple outputs.

I set `outputs = [ "bin" "lib" "dev" "out" ];` but nix complains
```
error: cycle detected in build of '/nix/store/jhv4qsdi5jm6my2r8lxkmw7lbkdaijh3-circt-1.56.1.drv' in the references of output 'bin' from output 'dev'
```

Trying to figure out why
