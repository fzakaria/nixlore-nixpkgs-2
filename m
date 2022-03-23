From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separateDebugInfo: Use --strip-unneeded
Date: Wed, 23 Mar 2022 07:34:57 +0000
Message-ID: <160259.rc832938937@nixpkgs.nixlore.dev>
In-Reply-To: <160259.rc809943745@nixpkgs.nixlore.dev>
References: <160259@nixpkgs.nixlore.dev> <160259.rc809943745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160259#discussion_r832938937
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
> @@ -34,7 +34,7 @@ _separateDebugInfo() {
>          # firmware blobs in QEMU.)
>          (
>              $OBJCOPY --only-keep-debug "$i" "$dst/${id:0:2}/${id:2}.debug"
> -            $STRIP --strip-debug "$i"
> +            $STRIP --strip-unneeded "$i"

OK, all this sounds more like future improvements.
