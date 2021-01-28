From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixUnstable: patch #4470 (ETag) (#111005)
Date: Thu, 28 Jan 2021 19:33:13 +0000
Message-ID: <111035.rc566355492@nixpkgs.nixlore.dev>
In-Reply-To: <111035.patch.c560b41d4470@nixpkgs.nixlore.dev>
References: <111035@nixpkgs.nixlore.dev> <111035.patch.c560b41d4470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111035#discussion_r566355492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -216,6 +216,15 @@ in rec {
>        sha256 = "0qhd3nxvqzszzsfvh89xhd239ycqb0kq2n0bzh9br78pcb60vj3g";
>      };
>  
> +    patches = [
> +      # Fix the ETag bug. PR merged. Remove when updating to >= 20210125
> +      # https://github.com/NixOS/nixpkgs/pull/109309#issuecomment-768331750
> +      (fetchpatch {

fetchpatch is missing in inputs.
