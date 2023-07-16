From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nodejs: fix cross-compilation from aarch64-linux to x86_64-linux
Date: Sun, 16 Jul 2023 22:58:31 +0000
Message-ID: <238377.rc1264759750@nixpkgs.nixlore.dev>
In-Reply-To: <238377.patch.e29c3309399b@nixpkgs.nixlore.dev>
References: <238377@nixpkgs.nixlore.dev> <238377.patch.e29c3309399b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238377#discussion_r1264759750
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/common-gypi-cross.patch b/pkgs/development/web/nodejs/common-gypi-cross.patch
> @@ -0,0 +1,84 @@
> +Fixes target toolchain arguments being passed to the host toolchain when

Can you remove this file now, since it is fetched with `fetchpatch`?
