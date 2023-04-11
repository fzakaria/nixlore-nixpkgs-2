From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 07:27:36 +0000
Message-ID: <209870.c1502823265@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1502823265
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally `.../gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include` is injected by `cc-wrapper` via `-idirafter` to have lower priority compared to `-isystem`. Something pulls it back in as `-isystem`.
