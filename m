From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: disable tests on riscv
Date: Sun, 03 Sep 2023 16:22:58 +0000
Message-ID: <237936.c1704346224@nixpkgs.nixlore.dev>
In-Reply-To: <237936@nixpkgs.nixlore.dev>
References: <237936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237936#issuecomment-1704346224
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a upstream bug that leads to wrong DES encryption by using i386 headers for riscv & ppc64el, see https://github.com/libressl/portable/pull/816#discussion_r1314283771.
