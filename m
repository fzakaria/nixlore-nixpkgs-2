From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: 2020.1.2007551 -> 2020.1.2179737
Date: Thu, 02 Dec 2021 04:34:32 +0000
Message-ID: <148241.rc760755815@nixpkgs.nixlore.dev>
In-Reply-To: <148241.rc760753971@nixpkgs.nixlore.dev>
References: <148241@nixpkgs.nixlore.dev> <148241.rc760753971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148241#discussion_r760755815
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "p4";
> -  version = "2020.1.2007551";
> +  version = "2020.1.2179737";

I intentionally picked last year's tarball because it is backported infrequently, and given the download URL situation this would allow the package to "work" with lower maintenance.

Your archived tarball is a better fix though. Thanks for setting that up. I hope they merge it soon.
