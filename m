From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Address sanitizer is missing a library on Darwin arm64
Date: Thu, 04 Aug 2022 15:14:48 +0000
Message-ID: <185141.c1205395157@nixpkgs.nixlore.dev>
In-Reply-To: <185141@nixpkgs.nixlore.dev>
References: <185141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185141#issuecomment-1205395157
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `asan` is not supported on `aarch64-darwin` by `gcc` so far. I only see `x86_64-darwin` and `aarch64-linux` in the default target selector: https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=libsanitizer/configure.tgt;h=fb89df4935cc24ef21e13ef9aae68fb78b87f43e;hb=HEAD#l67
