From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Sat, 25 Mar 2023 12:01:28 +0000
Message-ID: <219493.rc1148358144@nixpkgs.nixlore.dev>
In-Reply-To: <219493.rc1147612748@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev> <219493.rc1147612748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#discussion_r1148358144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -226,17 +318,27 @@ in rec {
> [...]
> +      "-DWITH_SYSTEM_ARROW:BOOL=ON"
> +      "-DWITH_SYSTEM_BOOST:BOOL=ON"
> +      "-DWITH_SYSTEM_CIMG:BOOL=ON"
> +      "-DWITH_SYSTEM_JSONCPP:BOOL=ON"
> +      "-DWITH_SYSTEM_GTEST:BOOL=ON"
> +      "-DWITH_SYSTEM_ROCKSDB:BOOL=ON"
> +      "-DWITH_SYSTEM_UTF8PROC:BOOL=ON"
> +      "-DWITH_SYSTEM_ZSTD:BOOL=ON"

If it is all the same, I'd like to leave it as is.
