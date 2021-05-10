From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: 0.7.3 -> 0.7.4
Date: Mon, 10 May 2021 16:57:49 +0000
Message-ID: <122396.rc629522260@nixpkgs.nixlore.dev>
In-Reply-To: <122396.patch.40eeb2c6d370@nixpkgs.nixlore.dev>
References: <122396@nixpkgs.nixlore.dev> <122396.patch.40eeb2c6d370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122396#discussion_r629522260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/octopus/default.nix b/pkgs/applications/science/biology/octopus/default.nix
> @@ -2,27 +2,15 @@
> [...]
>  
> -  patches = [
> -    # Backport TZ patchs (https://github.com/luntergroup/octopus/issues/149)
> -    (fetchpatch {
> -      url = "https://github.com/luntergroup/octopus/commit/3dbd8cc33616129ad356e99a4dae82e4f6702250.patch";
> -      sha256 = "sha256-UCufVU9x+L1zCEhkr/48KFYRvh8w26w8Jr+O+wULKK8=";
> -    })
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
