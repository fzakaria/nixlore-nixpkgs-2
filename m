From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: 2.3.1 -> 2.3.2
Date: Fri, 22 Oct 2021 11:33:33 +0000
Message-ID: <141872.rc734461149@nixpkgs.nixlore.dev>
In-Reply-To: <141872.rc730285231@nixpkgs.nixlore.dev>
References: <141872@nixpkgs.nixlore.dev> <141872.rc730285231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141872#discussion_r734461149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -4,12 +4,12 @@
> [...]
> +  version = "2.3.2";
>    src = fetchFromGitHub {
>      owner = "koka-lang";
>      repo = "koka";
>      rev = "v${version}";
> -    sha256 = "18f4hsqgc6c0cnayabj311n438fjhf217j1kjaysa8w4k4pxl58z";
> +    sha256 = "0q0mndqrhvnlp2k6cd88fcd748w0s5j3y6j6a4fdgmhxzck7s3zv";
>      fetchSubmodules = true;

> That wouldn't really have an advantage

It has, we don't need to check which version they pin.
