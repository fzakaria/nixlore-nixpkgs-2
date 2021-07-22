From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Thu, 22 Jul 2021 19:10:44 +0000
Message-ID: <122828.rc675093283@nixpkgs.nixlore.dev>
In-Reply-To: <122828.rc674661813@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.rc674661813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r675093283
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/update-src-libs.sh b/pkgs/applications/science/misc/openmodelica/omlibrary/update-src-libs.sh
> @@ -0,0 +1,38 @@
> [...]
> +  (
> +    T=`mktemp -d`
> +    trap "rm -rf $T" EXIT INT PIPE
> +    cd $T
> +    cat >check.nix <<EOF
> +with import <nixpkgs> {};
> +fetchgit `cat $CWD/../mkderivation/src-main.nix`
> +    EOF

No objections. f1292a953e5
