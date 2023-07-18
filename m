From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: fix cross-compilation
Date: Tue, 18 Jul 2023 16:26:30 +0000
Message-ID: <241958.c1640550275@nixpkgs.nixlore.dev>
In-Reply-To: <241958@nixpkgs.nixlore.dev>
References: <241958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241958#issuecomment-1640550275
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I actually wonder if this won't always cross-compile, even without pkgsCross...)

It does not; the device-specific builds require native or cross-compilation to be used explicitly, by design. It's *just* another package, so it uses the usual Nixpkgs semantics. Since it only exposes here the aarch64 platform, it'll only work when builds are for aarch64.
