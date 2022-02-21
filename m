From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add mips64 support
Date: Mon, 21 Feb 2022 05:50:06 +0000
Message-ID: <161165.rc810796177@nixpkgs.nixlore.dev>
In-Reply-To: <161165.rc810794510@nixpkgs.nixlore.dev>
References: <161165@nixpkgs.nixlore.dev> <161165.rc810794510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161165#discussion_r810796177
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
> @@ -11,6 +11,7 @@ let
>      "armv6l" = "armv6l";
>      "armv7l" = "armv6l";
>      "powerpc64le" = "ppc64le";
> +    "mips64el" = "mips64le";

sorry about that; fixed in new push.
