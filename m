From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: 0.7.1 -> 0.8.0
Date: Wed, 23 Mar 2022 04:27:53 +0000
Message-ID: <165145.rc832836724@nixpkgs.nixlore.dev>
In-Reply-To: <165145.patch.0880b7eae1fa@nixpkgs.nixlore.dev>
References: <165145@nixpkgs.nixlore.dev> <165145.patch.0880b7eae1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165145#discussion_r832836724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -10,25 +10,16 @@
> [...]
>      rev = version;
> -    sha256 = "0c9kmrw6pcda68li04b5j2kmsgdw1q463qlc32wn96zn9hl82v6m";
> +    sha256 = "1wdla4ryif1ss37aqi61lcvzddvf568wyh5s3xv1lrryh4al9vpd";
>    };
>  
> -  patches = [
> -    # Remove when bumping past 0.7.1
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
