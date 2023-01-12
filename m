From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Thu, 12 Jan 2023 06:55:13 +0000
Message-ID: <209055.c1379889222@nixpkgs.nixlore.dev>
In-Reply-To: <209055@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#issuecomment-1379889222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The segfaults that ofborg is showing should get fixed by this:

https://github.com/NixOS/nixpkgs/pull/209870/commits/be8a6c9f7f33702cafab9282a61cae044aff50c8

https://github.com/amjoseph-nixpkgs/nixpkgs/blob/pr/stdenv/external-gcc-bootstrap/pkgs/development/libraries/glibc/default.nix#L68-L88
