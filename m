From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturinBuildHook: specify python interpreter
Date: Fri, 12 Mar 2021 17:36:15 +0000
Message-ID: <116001.rc593345600@nixpkgs.nixlore.dev>
In-Reply-To: <116001.rc592957524@nixpkgs.nixlore.dev>
References: <116001@nixpkgs.nixlore.dev> <116001.rc592957524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116001#discussion_r593345600
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
> @@ -19,6 +19,7 @@ maturinBuildHook() {
>          --target @rustTargetPlatformSpec@ \
>          --manylinux off \
>          --strip \
> +        --interpreter $(command -v python) \

In CPython cross-compilation does not really get much attention, so many downstreams such as Nixpkgs and Yocto have their patches.
