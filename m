From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: revert "do not install sys-include headers for cross-compilers."
Date: Wed, 26 Jul 2023 17:09:09 +0000
Message-ID: <245550.c1652199947@nixpkgs.nixlore.dev>
In-Reply-To: <245550@nixpkgs.nixlore.dev>
References: <245550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245550#issuecomment-1652199947
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And also tested on @Cynerd 's config as:

```
$ nix build .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.ubootTurrisMox --override-input nixpkgs ~/patched-staging
```

The change recovered the build.
