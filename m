From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect: 1.4.8 -> 1.4.9
Date: Wed, 25 Jan 2023 12:15:59 +0000
Message-ID: <212587.rc1086565007@nixpkgs.nixlore.dev>
In-Reply-To: <212587.rc1086564536@nixpkgs.nixlore.dev>
References: <212587@nixpkgs.nixlore.dev> <212587.rc1086564536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212587#discussion_r1086565007
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
> @@ -1,22 +1,19 @@
> [...]
> -    owner = "yuezk";
> -    repo = "GlobalProtect-openconnect";
> -    fetchSubmodules = true;
> -    rev = "v${version}";
> -    sha256 = "sha256-PQAlGeHVayImKalCNv2SwPcxD0ts4BVSqeo1hKYmnMA=";
> +  src = fetchurl {
> +    url = "https://github.com/yuezk/GlobalProtect-openconnect/releases/download/v${version}/globalprotect-openconnect-${version}.tar.gz";
> +    sha256 = "0b7s3gf0gznlpmf9dxfq77254zlxmpajhzzn3scrdrvf413sjl0f";

Also, what's the reason for using `fetchurl` instead?
