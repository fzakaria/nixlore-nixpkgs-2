From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.16 -> 4.18
Date: Fri, 16 Dec 2022 20:55:31 +0000
Message-ID: <206449.rc1051152112@nixpkgs.nixlore.dev>
In-Reply-To: <206449.patch.ae8a8790e1b8@nixpkgs.nixlore.dev>
References: <206449@nixpkgs.nixlore.dev> <206449.patch.ae8a8790e1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206449#discussion_r1051152112
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -48,7 +48,7 @@ let
>  
>          ${lib.concatMapStringsSep "\n" (
>            file: "ln -s ${file.archive} util/crossgcc/tarballs/${file.name}"
> -          ) (callPackage ./stable.nix { })
> +          ) (callPackage ./sources.nix { })

Keep `stable.nix` as filename.
