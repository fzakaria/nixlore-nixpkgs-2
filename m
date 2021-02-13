From: "Mizux" <Mizux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Sat, 13 Feb 2021 20:39:44 +0000
Message-ID: <112951.rc575711211@nixpkgs.nixlore.dev>
In-Reply-To: <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev> <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#discussion_r575711211
X-GitHub-Login: Mizux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -1,30 +1,74 @@
> [...]
>      cat <<EOF > Makefile.local
> -    UNIX_ABSL_DIR=${abseil-cpp}
> -    UNIX_GFLAGS_DIR=${gflags}
> -    UNIX_GLOG_DIR=${glog}
> -    UNIX_PROTOBUF_DIR=${protobuf}
> -    UNIX_CBC_DIR=${cbc}
> +      UNIX_ABSL_DIR=${abseil-cpp}
> +      UNIX_GFLAGS_DIR=${gflags}

can remove UNIX_GFLAGS_DIR and UNIX_GLOG_DIR
