From: "calavera" <calavera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Thu, 06 Apr 2023 15:54:04 +0000
Message-ID: <224814.rc1159984729@nixpkgs.nixlore.dev>
In-Reply-To: <224814.rc1159074423@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.rc1159074423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1159984729
X-GitHub-Login: calavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -10,13 +10,13 @@
> [...]
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-JwrTwCn4qXcjXjy4cPYM3WCblJS0J5Xxnc6WESMwCpU=";
> +    sha256 = "sha256-un+GQflxhMHCMH5UEeUVsYx59ryn7MR4ApooeOuhccc=";
>    };
>  
>    cargoSha256 = "sha256-p3q5S6IFQQgNp/MHGSUE1DVLFyMLWDTv/dxrUACKSWo=";

Those git dependencies are only for development, why is trying to build with them? I'm not really familiar at how all this works.

Sorry if I'm opening a can of worms, but why does Nix need to compile from source? I release [perfectly valid static binaries](https://github.com/cargo-lambda/cargo-lambda/releases) that Nix could download. That's what other package managers like Homebrew do.
