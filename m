From: "gou4shi1" <gou4shi1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect: 1.4.8 -> 1.4.9
Date: Wed, 25 Jan 2023 16:18:00 +0000
Message-ID: <212587.rc1086851888@nixpkgs.nixlore.dev>
In-Reply-To: <212587.patch.464e87c40d8a@nixpkgs.nixlore.dev>
References: <212587@nixpkgs.nixlore.dev> <212587.patch.464e87c40d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212587#discussion_r1086851888
X-GitHub-Login: gou4shi1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
> @@ -1,22 +1,19 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "yuezk";
> -    repo = "GlobalProtect-openconnect";
> -    fetchSubmodules = true;
> -    rev = "v${version}";
> -    sha256 = "sha256-PQAlGeHVayImKalCNv2SwPcxD0ts4BVSqeo1hKYmnMA=";
> +  src = fetchurl {

FYI
> Also, what's the reason for using fetchurl instead?

> I failed to fetch [the new submodule](https://github.com/yuezk/GlobalProtect-openconnect/blob/8ca261055096c3a740b096a8d8106028bb82d76f/.gitmodules#L10) in my NixOS, may related to https://github.com/NixOS/nixpkgs/issues/195117
