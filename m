From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.5.1 -> unstable-2020-06-27
Date: Sun, 25 Apr 2021 07:07:23 +0000
Message-ID: <120480.rc619763801@nixpkgs.nixlore.dev>
In-Reply-To: <120480.patch.688990ec8914@nixpkgs.nixlore.dev>
References: <120480@nixpkgs.nixlore.dev> <120480.patch.688990ec8914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120480#discussion_r619763801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libchewing/default.nix b/pkgs/development/libraries/libchewing/default.nix
> @@ -1,20 +1,24 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/chewing/libchewing/releases/download/v${version}/libchewing-${version}.tar.bz2";
> -    sha256 = "0aqp2vqgxczydpn7pxi7r6xf3l1hgl710f0gbi1k8q7s2lscc24p";
> +  src = fetchFromGitHub {
> +    owner = "chewing";
> +    repo = "libchewing";
> +    rev = "452f622";

Please use the long sha.
