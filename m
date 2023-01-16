From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: extend buffer overflow check coverage (`-D_FORTIFY_SOURCE=3`)
Date: Mon, 16 Jan 2023 19:39:48 +0000
Message-ID: <211122.c1384477623@nixpkgs.nixlore.dev>
In-Reply-To: <211122@nixpkgs.nixlore.dev>
References: <211122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211122#issuecomment-1384477623
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc will issue a warning through `<features.h>` if compiling with GCC < 12 or Clang < 9. This might break packages relying on non‐specific `-Werror`.
