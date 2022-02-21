From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add mips64 support
Date: Mon, 21 Feb 2022 05:45:43 +0000
Message-ID: <161165.rc810794510@nixpkgs.nixlore.dev>
In-Reply-To: <161165.r888219985@nixpkgs.nixlore.dev>
References: <161165@nixpkgs.nixlore.dev> <161165.r888219985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161165#discussion_r810794510
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
> @@ -11,6 +11,7 @@ let
>      "armv6l" = "armv6l";
>      "armv7l" = "armv6l";
>      "powerpc64le" = "ppc64le";
> +    "mips64el" = "mips64le";

I don't understand why this is being added? It's for the binary bootstrap which doesn't seem to exist for this arch?
