From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_linux-pam:_Drop_musl_patch_that=E2=80=99s_appli?= =?utf-8?q?ed_upstream?=
Date: Thu, 07 Jan 2021 17:19:23 +0000
Message-ID: <108693.rc553467959@nixpkgs.nixlore.dev>
In-Reply-To: <108693.rc553462281@nixpkgs.nixlore.dev>
References: <108693@nixpkgs.nixlore.dev> <108693.rc553462281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108693#discussion_r553467959
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -76,8 +76,7 @@ stdenv.mkDerivation (rec {
>    outputs = [ "out" "info" ];
>  
>    nativeBuildInputs = [ perl xz.bin ]
> -    ++ optionals stdenv.hostPlatform.isCygwin [ autoreconfHook texinfo ]   # due to patch
> -    ++ optionals stdenv.hostPlatform.isMusl [ autoreconfHook bison ];   # due to patch
> +    ++ optionals stdenv.hostPlatform.isCygwin [ autoreconfHook texinfo ];  # due to patch

I didn't see that it is in its own commit. It should work then.
