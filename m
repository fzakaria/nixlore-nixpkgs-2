From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Colmap: 3.5 -> 3.6 and fix colmapWithCuda build
Date: Wed, 30 Dec 2020 19:04:26 +0000
Message-ID: <107962.rc550296779@nixpkgs.nixlore.dev>
In-Reply-To: <107962.patch.b740afa546fd@nixpkgs.nixlore.dev>
References: <107962@nixpkgs.nixlore.dev> <107962.patch.b740afa546fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107962#discussion_r550296779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -7,22 +7,15 @@ assert !cudaSupport || cudatoolkit != null;
> [...]
>       repo = "colmap";
>       rev = version;
> -     sha256 = "1vnb62p0y2bnga173wmjs0lnyqdjikv0fkcxjzxm8187khk2lly8";
> +     sha256 = "1kfivdmhpmdxjjf30rr57y2iy7xmdpg4h8aw3qgacv8ckfpgda3n";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Remove fetchpatch from inputs.
