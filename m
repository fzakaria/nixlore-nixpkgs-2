From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.ppc64.libffi: pull patch to support gcc-12
Date: Thu, 02 Jun 2022 21:23:29 +0000
Message-ID: <175914.c1145354984@nixpkgs.nixlore.dev>
In-Reply-To: <175914@nixpkgs.nixlore.dev>
References: <175914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175914#issuecomment-1145354984
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made patch unconditional and inlined it to avoid `fetchpatch` circular depend.
