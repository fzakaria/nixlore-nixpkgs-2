From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kssd: 1.1 -> 2.21; enable aarch64-linux support
Date: Fri, 03 Nov 2023 09:58:43 +0000
Message-ID: <243431.rc1381420790@nixpkgs.nixlore.dev>
In-Reply-To: <243431.patch.10c3a4062187@nixpkgs.nixlore.dev>
References: <243431@nixpkgs.nixlore.dev> <243431.patch.10c3a4062187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243431#discussion_r1381420790
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kssd/default.nix b/pkgs/applications/science/biology/kssd/default.nix
> @@ -1,38 +1,56 @@
> [...]
>    patches = [
> -    # Pull upstream patch for -fno-common toolchain support:
> -    #   https://github.com/yhg926/public_kssd/pull/9
>      (fetchpatch {
> -      name = "fno-common.patch";
> -      url = "https://github.com/yhg926/public_kssd/commit/cdd1e8aae256146f5913a3b4c723b638d53bdf27.patch";
> -      sha256 = "sha256-HhaTRqPfKR+ouh0PwEH6u22pbuqbX2OypRzw8BXm0W4=";
> +      name = "allocate-enough-memory.patch";

@natsukium can you add comment referencing PR
