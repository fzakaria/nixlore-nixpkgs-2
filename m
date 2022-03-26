From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: install manpages, docs
Date: Sat, 26 Mar 2022 10:46:04 +0000
Message-ID: <165696.rc835750189@nixpkgs.nixlore.dev>
In-Reply-To: <165696.patch.eb7d3b1ddd0f@nixpkgs.nixlore.dev>
References: <165696@nixpkgs.nixlore.dev> <165696.patch.eb7d3b1ddd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165696#discussion_r835750189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xh/default.nix b/pkgs/tools/networking/xh/default.nix
> @@ -38,6 +38,11 @@ rustPlatform.buildRustPackage rec {
>        --fish completions/xh.fish \
>        --zsh completions/_xh
>  
> +    installManPage doc/xh.1
> +    ln -s ./xh.1.gz $out/share/man/man1/xhs.1

```suggestion
```
nix automatically compresses the manpage later.
