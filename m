From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpio: 2.13 -> 2.14
Date: Thu, 04 May 2023 20:52:01 +0000
Message-ID: <229377.rc1185501030@nixpkgs.nixlore.dev>
In-Reply-To: <229377.patch.576c04a3c895@nixpkgs.nixlore.dev>
References: <229377@nixpkgs.nixlore.dev> <229377.patch.576c04a3c895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229377#discussion_r1185501030
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/cpio/default.nix b/pkgs/tools/archivers/cpio/default.nix
> @@ -2,34 +2,13 @@
> [...]
>  
>    src = fetchurl {
>      url = "mirror://gnu/cpio/cpio-${version}.tar.bz2";
> -    sha256 = "0vbgnhkawdllgnkdn6zn1f56fczwk0518krakz2qbwhxmv2vvdga";
> +    sha256 = "/NwV1g9yZ6b8fvzWudt7bIlmxPL7u5ZMJNQTNv0/LBI=";
>    };
>  
> -  patches = let

`fetchpatch` is no more used in the derivation, it can be removed L1.
