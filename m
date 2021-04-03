From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.13.0 -> unstable-2021-04-02
Date: Sat, 03 Apr 2021 17:48:05 +0000
Message-ID: <118418.rc606691157@nixpkgs.nixlore.dev>
In-Reply-To: <118418.rc606690654@nixpkgs.nixlore.dev>
References: <118418@nixpkgs.nixlore.dev> <118418.rc606690654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118418#discussion_r606691157
X-GitHub-Login: erictapen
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

I guess we could, but I don't have the time for it. Just wanted to update this to bump openimagedenoise tbh.
