From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Tue, 05 Apr 2022 17:12:50 +0000
Message-ID: <165846.rc843076783@nixpkgs.nixlore.dev>
In-Reply-To: <165846.rc843072536@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.rc843072536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r843076783
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,56 +1,31 @@
> [...]
> +      url = "ftp://ftp.infradead.org/pub/openconnect/openconnect-${version}.tar.gz";
> +      sha256 = "sha256-wUUjhMb3lrruRdTpGa4b/CgdbIiGLh9kaizFE/xE5Ys=";
> +    };
> +  };
>  
> -  src =
> -    if head then fetchFromGitLab {
> +  openconnect_unstable = common rec {

Yeah, right, I carried that over from the other attrset :sweat_smile: Thanks for the review!
