From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.gdb: fix formatting for 32-bit systems
Date: Sat, 21 May 2022 08:01:46 +0000
Message-ID: <173844.c1133560246@nixpkgs.nixlore.dev>
In-Reply-To: <173844@nixpkgs.nixlore.dev>
References: <173844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173844#issuecomment-1133560246
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looking at the affected format strings at https://sourceware.org/pipermail/gdb-patches/2022-May/189288.html they only attempt to print digits and don't chase any pointers. That should only print garbage values.
