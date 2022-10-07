From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update socket2 in (some) packages for Rust 1.64 compatibility
Date: Fri, 07 Oct 2022 09:23:52 +0000
Message-ID: <194845.rc989883313@nixpkgs.nixlore.dev>
In-Reply-To: <194845.patch.bccd2d144fec@nixpkgs.nixlore.dev>
References: <194845@nixpkgs.nixlore.dev> <194845.patch.bccd2d144fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194845#discussion_r989883313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cliscord/default.nix b/pkgs/misc/cliscord/default.nix
> @@ -1,21 +1,29 @@
> [...]
> +, fetchpatch
> +, Security
> +}:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cliscord";
> -  version = "unstable-2020-12-08";
> +  version = "0.0.2";

```suggestion
  version = "unstable-2022-10-07";
```
