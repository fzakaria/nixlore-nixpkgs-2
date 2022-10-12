From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 22.1.7 -> 22.2.1
Date: Wed, 12 Oct 2022 16:32:47 +0000
Message-ID: <195682.rc993681614@nixpkgs.nixlore.dev>
In-Reply-To: <195682.rc993677410@nixpkgs.nixlore.dev>
References: <195682@nixpkgs.nixlore.dev> <195682.rc993677410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195682#discussion_r993681614
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/musl-stacksize.patch b/pkgs/development/libraries/mesa/musl-stacksize.patch
> @@ -0,0 +1,37 @@
> +From: https://github.com/void-linux/void-packages/blob/b9f58f303ae23754c95d5d1fe87a98b5a2d8f271/srcpkgs/mesa/patches/musl-stacksize.patch

Good catch. (I was also forgetting to retry building `pkgsMusl.mesa`)
