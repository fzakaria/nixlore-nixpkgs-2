From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcgroup: 0.41 -> 0.42.2
Date: Sat, 23 Jan 2021 12:28:36 +0000
Message-ID: <110560.rc563147128@nixpkgs.nixlore.dev>
In-Reply-To: <110560.patch.32fdb916a125@nixpkgs.nixlore.dev>
References: <110560@nixpkgs.nixlore.dev> <110560.patch.32fdb916a125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110560#discussion_r563147128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libcgroup/default.nix b/pkgs/os-specific/linux/libcgroup/default.nix
> @@ -1,26 +1,21 @@
> [...]
> -  version = "0.41";
> +  version = "0.42.2";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/libcg/${pname}-${version}.tar.bz2";
> -    sha256 = "0lgvyq37gq84sk30sg18admxaj0j0p5dq3bl6g74a1ppgvf8pqz4";
> +  src = fetchFromGitHub {
> +    owner = pname;

I am not sure if this is credible. There website does not link it.
