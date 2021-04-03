From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 1.2.2 -> 1.3.0
Date: Sat, 03 Apr 2021 17:37:38 +0000
Message-ID: <118419.rc606690066@nixpkgs.nixlore.dev>
In-Reply-To: <118419.r627474078@nixpkgs.nixlore.dev>
References: <118419@nixpkgs.nixlore.dev> <118419.r627474078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118419#discussion_r606690066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -7,15 +7,27 @@
> [...]
> +  version = "1.15.0.2021-04-02";
>  
>    src = fetchFromGitHub {
>      owner  = pname;
>      repo   = pname;
> -    rev    = "v${version}";
> -    sha256 = "1l74xkpwwxc38k2ngg7mpvswziiy91yxslgfad6688hh1n5jvayd";
> +    # ISPC release 1.15.0 doesn't build against LLVM 11.1, only against 11.0. So we

Can we fetch patches instead?
