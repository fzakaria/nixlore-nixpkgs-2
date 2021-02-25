From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-deb: 1.24.0 -> 1.29.1 + build fix
Date: Thu, 25 Feb 2021 07:38:18 +0000
Message-ID: <114311.rc582604850@nixpkgs.nixlore.dev>
In-Reply-To: <114311.patch.a422684c87c3@nixpkgs.nixlore.dev>
References: <114311@nixpkgs.nixlore.dev> <114311.patch.a422684c87c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114311#discussion_r582604850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-deb/default.nix b/pkgs/tools/package-management/cargo-deb/default.nix
> @@ -8,24 +8,26 @@
> [...]
> +  version = "1.29.1";
>  
>    src = fetchFromGitHub {
>      owner = "mmstick";
>      repo = pname;
> -    rev = "b49351f6770aa7aeb053dd1d4a02d6b086caad2a";
> -    sha256 = "1hs96yv0awgi7ggpxp7k3n21jpv642sm0529b21hs9ib6kp4vs8s";
> +    rev = "86d02f9cacaf4a4f9b576e2dbd9dad65baa61a0d";

Can we use an upstream tag?
