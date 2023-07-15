From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann-c-client: fix sources location
Date: Sat, 15 Jul 2023 02:56:18 +0000
Message-ID: <243239.rc1264297811@nixpkgs.nixlore.dev>
In-Reply-To: <243239.patch.1dafcf11b3c9@nixpkgs.nixlore.dev>
References: <243239@nixpkgs.nixlore.dev> <243239.patch.1dafcf11b3c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243239#discussion_r1264297811
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/riemann-c-client/default.nix b/pkgs/tools/misc/riemann-c-client/default.nix
> @@ -1,14 +1,12 @@
> [...]
>    version = "1.10.5";
>  
> -  src = fetchFromGitHub {
> -    owner = "algernon";
> -    repo = "riemann-c-client";
> -    rev = "riemann-c-client-${version}";
> -    sha256 = "sha256-LuI9XFDPx0qw/+kkpXd0FOMESERAp31R1+ttkGuJnPA=";
> +  src = fetchurl {

please use `fetchFromGitea`
