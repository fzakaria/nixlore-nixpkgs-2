From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Fri, 14 Apr 2023 21:00:19 +0000
Message-ID: <226145.rc1167271015@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1167271015
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -221,6 +221,28 @@ rec {
> [...]
>  
> +  #
> +  # UEFI
> +  #
> +
> +  i686-uefi = {
> +    config = "i686-unknown-windows-gnu";
> +    rust.config = "x86_64-unknown-uefi";

Should this be [`i686-unknown-uefi`](https://github.com/rust-lang/rust/blob/master/compiler/rustc_target/src/spec/i686_unknown_uefi.rs)?

```suggestion
    rust.config = "i686-unknown-uefi";
```
