From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: Revert passing `COMPILER_RT_OS_DIR` and not symlinking libs
Date: Sun, 09 May 2021 23:28:56 +0000
Message-ID: <122399.c835937961@nixpkgs.nixlore.dev>
In-Reply-To: <122399@nixpkgs.nixlore.dev>
References: <122399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122399#issuecomment-835937961
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```haskell
nix-build -E '(import ./. { crossSystem = { config = "x86_64-unknown-linux-musl"; useLLVM = true; }; }).stdenv'
```
worked just fine!
