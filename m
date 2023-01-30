From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: 0.10.0 -> unstable-2023-01-29
Date: Mon, 30 Jan 2023 20:45:25 +0000
Message-ID: <213267.rc1091127847@nixpkgs.nixlore.dev>
In-Reply-To: <213267.patch.06667ffdc8d6@nixpkgs.nixlore.dev>
References: <213267@nixpkgs.nixlore.dev> <213267.patch.06667ffdc8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213267#discussion_r1091127847
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcbor/default.nix b/pkgs/development/libraries/libcbor/default.nix
> @@ -13,28 +13,28 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libcbor";
> -  version = "0.10.0";
> +  version = "unstable-2023-01-29";

Can you add a short note why latest release is not good enough? Would the next one be good enough?
