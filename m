From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Sat, 22 Oct 2022 12:20:00 +0000
Message-ID: <195606.rc1002456265@nixpkgs.nixlore.dev>
In-Reply-To: <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1002456265
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -31,21 +30,21 @@
> [...]
> -    i686-linux = "linux-i686";
> -    x86_64-darwin = "darwin-x86_64";
> +    #i686-linux = "linux-i686";
> +    #x86_64-darwin = "darwin-x86_64";
> +    x86_64-darwin = "darwin-universal";
>      aarch64-darwin = "darwin-universal";
> -    aarch64-linux = "linux-aarch64";
> +    #aarch64-linux = "linux-aarch64";

same here about comments
