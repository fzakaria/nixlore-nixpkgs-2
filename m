From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vim: add a utility plugin, a few themes and bump the rest
Date: Tue, 25 Jul 2023 13:32:31 +0000
Message-ID: <245275.rc1273553089@nixpkgs.nixlore.dev>
In-Reply-To: <245275.rc1273444235@nixpkgs.nixlore.dev>
References: <245275@nixpkgs.nixlore.dev> <245275.rc1273444235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245275#discussion_r1273553089
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1307,8 +1307,8 @@ final: prev:
>      src = fetchFromGitHub {
>        owner = "p00f";
>        repo = "clangd_extensions.nvim";
> -      rev = "b41da6b0838bd07d1d241f6bc09d054dc5f551fd";
> -      sha256 = "04q642hjifrnhffb6vzg2km2vvw3fvghr9rh7l9s37ja4m3g2n3v";
> +      rev = "4a822fca87c40099a4e8b27f396e7b24114b60d0";
> +      sha256 = "1jw9hrb4577vn6yx037bd7diklcpkajasw7mv70mdwlxckdvvn02";

feel free to open an issue for this, might also be worth considering switching to [nurl](https://github.com/nix-community/nurl) so we have better support for sourcehut and gitlab
