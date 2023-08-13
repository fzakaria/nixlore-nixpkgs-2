From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Sun, 13 Aug 2023 01:09:16 +0000
Message-ID: <248456.c1676171012@nixpkgs.nixlore.dev>
In-Reply-To: <248456@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#issuecomment-1676171012
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's super annoying. Why does nix pass an absolute path for both CMAKE_INSTALL_BINDIR  and CMAKE_INSTALL_LIBDIR? Aren't those both supposed to be relative to CMAKE_INSTALL_PREFIX? I pushed a fix to serenity upstream that I figured would fix the macOS builds but ended up breaking the Linux ones :/
