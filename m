From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_remove_null_overwrites,_fix_tsm_packag?= =?utf-8?q?e_name,_move_openafs=5F1=E2=80=A6?=
Date: Wed, 07 Dec 2022 10:37:08 +0000
Message-ID: <187862.rc1042040445@nixpkgs.nixlore.dev>
In-Reply-To: <187862.patch.cc7deb7e4a1b@nixpkgs.nixlore.dev>
References: <187862@nixpkgs.nixlore.dev> <187862.patch.cc7deb7e4a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187862#discussion_r1042040445
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/default.nix b/pkgs/servers/openafs/1.8/default.nix
> @@ -18,8 +18,10 @@
>  , withDevdoc ? false
>  , doxygen
>  , dblatex # Extra developer documentation
> +, withNcurses

This is now a required parameter, and shouldn’t be.
