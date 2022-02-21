From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add mips64 support
Date: Mon, 21 Feb 2022 05:43:17 +0000
Message-ID: <161165.rc810793705@nixpkgs.nixlore.dev>
In-Reply-To: <161165.patch.9b6355eca20d@nixpkgs.nixlore.dev>
References: <161165@nixpkgs.nixlore.dev> <161165.patch.9b6355eca20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161165#discussion_r810793705
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.16.nix b/pkgs/development/compilers/go/1.16.nix
> @@ -45,7 +45,8 @@ let
>      "riscv64" = "riscv64";
>      "s390x" = "s390x";
>      "powerpc64le" = "ppc64le";
> -  }.${platform.parsed.cpu.name} or (throw "Unsupported system");
> +    "mips64el" = "mips64le";

This also needs to be added to 1.17 and 1.18.
