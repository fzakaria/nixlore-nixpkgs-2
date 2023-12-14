From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use `llvmPackages_14` from `apple_sdk_11_0`
Date: Thu, 14 Dec 2023 15:35:23 +0000
Message-ID: <253892.c1856071259@nixpkgs.nixlore.dev>
In-Reply-To: <253892@nixpkgs.nixlore.dev>
References: <253892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253892#issuecomment-1856071259
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same problem on 10.14 with `emacs-macport`:

```
❯ emacs --version
dyld: lazy symbol binding failed: Symbol not found: _aligned_alloc
  Referenced from: /nix/store/4x0dxbc13m9q68pphx9lwl61n0h97m9p-emacs-mac-macport-29.1/bin/emacs
  Expected in: /usr/lib/libSystem.B.dylib

dyld: Symbol not found: _aligned_alloc
  Referenced from: /nix/store/4x0dxbc13m9q68pphx9lwl61n0h97m9p-emacs-mac-macport-29.1/bin/emacs
  Expected in: /usr/lib/libSystem.B.dylib
```
