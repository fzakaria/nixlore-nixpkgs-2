From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxychains-ng: 4.15 -> 4.16
Date: Mon, 24 Jan 2022 01:02:37 +0000
Message-ID: <156338.rc790360061@nixpkgs.nixlore.dev>
In-Reply-To: <156338.patch.acd695f90171@nixpkgs.nixlore.dev>
References: <156338@nixpkgs.nixlore.dev> <156338.patch.acd695f90171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156338#discussion_r790360061
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
> @@ -6,29 +6,20 @@
> [...]
> -    sha256 = "128d502y8pn7q2ls6glx9bvibwzfh321sah5r5li6b6iywh2zqlc";
> +    sha256 = "sha256-uu/zN6W0ue526/3a9QeYg6J4HLaovZJVOYXksjouYok=";
>    };
>  
> -  patches = [
> -    # Fix build on aarch64-darwin, should be removed in v4.16
> -    # https://github.com/rofl0r/proxychains-ng/issues/400
> -    (fetchpatch {

Please remove the unused `fetchpatch` from args (line 4).
