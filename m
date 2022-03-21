From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Mon, 21 Mar 2022 07:32:21 +0000
Message-ID: <165020.rc830816872@nixpkgs.nixlore.dev>
In-Reply-To: <165020@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r830816872
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/2-dev.nix b/pkgs/development/compilers/go/2-dev.nix
> @@ -40,6 +40,8 @@ let
>      "armv6l" = "arm";
>      "armv7l" = "arm";
>      "powerpc64le" = "ppc64le";
> +    "mips64" = "mips64";
> +    "mips64el" = "mips64le";

Please drop the changes to `2-dev.nix` from this PR. This list of aches is out of order/sync with the other `go_1_` files. 

This derivation needs several other updates to match the others, I'll do all of it in a separate PR.
