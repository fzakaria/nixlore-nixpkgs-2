From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Sat, 11 Feb 2023 19:09:50 +0000
Message-ID: <202347.rc1103681889@nixpkgs.nixlore.dev>
In-Reply-To: <202347.rc1099301778@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.rc1099301778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1103681889
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -132,15 +132,17 @@ in rec {
> [...]
>        ''}
>  
>        chmod -R u+w $out
>  
>        nuke-refs $out/bin/*
>  
>        rpathify() {
> +        echo "Adding rpath to $i"

I agree that this is spammy, and will remove it.
