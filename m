From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcgroup: 0.41 -> 0.42.2
Date: Sat, 23 Jan 2021 14:03:08 +0000
Message-ID: <110560.rc563156283@nixpkgs.nixlore.dev>
In-Reply-To: <110560.rc563147128@nixpkgs.nixlore.dev>
References: <110560@nixpkgs.nixlore.dev> <110560.rc563147128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110560#discussion_r563156283
X-GitHub-Login: LeSuisse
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

It's what the [Fedora project is currently using](https://src.fedoraproject.org/rpms/libcgroup/blob/17704306e5f5e3a42edd3254f414c72996a5b138/f/libcgroup.spec#_7), the [mailing list libcg-devel](https://sourceforge.net/p/libcg/mailman/libcg-devel/) seems to match what's in the Git repository on GitHub and there are messages about features specific to GitHub (see this thread for example: https://sourceforge.net/p/libcg/mailman/libcg-devel/thread/20201130171650.14825-3-tom.hromatka%40oracle.com/#msg37165452).
