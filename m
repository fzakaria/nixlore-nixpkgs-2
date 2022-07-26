From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: fix the kernel build for PowerPC
Date: Tue, 26 Jul 2022 20:32:42 +0000
Message-ID: <182827.c1195951606@nixpkgs.nixlore.dev>
In-Reply-To: <182827@nixpkgs.nixlore.dev>
References: <182827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182827#issuecomment-1195951606
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi I thought patching only for this architecture would be better to avoid rebuilding the whole world for those not impacted. I seem to remember seeing quite a bit of conditional patches for packages closely tied with cross-compilation.
