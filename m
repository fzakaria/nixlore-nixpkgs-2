From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: fix cross-compilation
Date: Tue, 27 Jul 2021 10:11:17 +0000
Message-ID: <131653.c887387449@nixpkgs.nixlore.dev>
In-Reply-To: <131653@nixpkgs.nixlore.dev>
References: <131653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131653#issuecomment-887387449
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made it unconditional as requested.

@ofborg build libgpgerror pkgsCross.aarch64-multiplatform.libgpgerror
