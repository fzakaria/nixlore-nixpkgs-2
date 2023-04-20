From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: correct libfakeXinerama path
Date: Thu, 20 Apr 2023 17:29:47 +0000
Message-ID: <227155.rc1172899352@nixpkgs.nixlore.dev>
In-Reply-To: <227155.patch.11abc1fba02b@nixpkgs.nixlore.dev>
References: <227155@nixpkgs.nixlore.dev> <227155.patch.11abc1fba02b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227155#discussion_r1172899352
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/fix-paths.patch b/pkgs/tools/X11/xpra/fix-paths.patch
> @@ -31,7 +31,7 @@ index d5c1c8bb10..88c77e8142 100755
>  -            log.error("Error: cannot launch ldconfig -p to locate libfakeXinerama:")
>  -            log.error(" %s", e)
>  -    return find_lib("libfakeXinerama.so.1")
> -+    return "@libfakeXinerama@/lib/libfakeXinerama.so.1"
> ++    return "@libfakeXinerama@/lib/libfakeXinerama.so.1.0"

it got broken in https://github.com/NixOS/nixpkgs/pull/156183
