From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.16 -> 4.18
Date: Fri, 16 Dec 2022 20:56:36 +0000
Message-ID: <206449.rc1051153267@nixpkgs.nixlore.dev>
In-Reply-To: <206449.r1221454360@nixpkgs.nixlore.dev>
References: <206449@nixpkgs.nixlore.dev> <206449.r1221454360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206449#discussion_r1051153267
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/sources.nix b/pkgs/development/tools/misc/coreboot-toolchain/sources.nix
> @@ -0,0 +1,93 @@
> [...]
> +    name = "acpica-unix2-20220331.tar.gz";
> +    archive = fetchurl {
> +      sha256 = "0yjcl00nnnlw01sz6a1i5d3v75gr17mkbxkxfx2v344al33abk8w";
> +      url = "https://acpica.org/sites/acpica/files/acpica-unix2-20220331.tar.gz";
> +    };
> +  }
> +  {
> +    name = "llvm-15.0.0.src.tar.xz";

Remove, not used.
