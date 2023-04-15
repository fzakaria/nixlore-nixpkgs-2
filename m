From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Sat, 15 Apr 2023 17:52:04 +0000
Message-ID: <226145.rc1167615840@nixpkgs.nixlore.dev>
In-Reply-To: <226145.rc1167593570@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.rc1167593570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1167615840
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -221,6 +223,35 @@ rec {
> [...]
>  
> +  #
> +  # UEFI
> +  #
> +
> +  # See: https://github.com/rust-lang/rust/pull/56769/files#r241916113
> +  i686-uefi = {
> +    # config = "i686-unknown-windows-gnu";

Please read https://github.com/NixOS/nixpkgs/issues/226291 first :P
