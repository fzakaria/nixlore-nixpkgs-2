From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.llvmPackages_12.compiler-rt: fix build
Date: Sat, 17 Jul 2021 21:02:38 +0000
Message-ID: <130157.c881959536@nixpkgs.nixlore.dev>
In-Reply-To: <130157@nixpkgs.nixlore.dev>
References: <130157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130157#issuecomment-881959536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm this fixes build on i686. Is this patch even needed on non-i686? If not, it's annoying that this results in a rebuild for all archs.

We should not apply it unconditional even if it causes extra rebuilds because it would cause bitrot.
