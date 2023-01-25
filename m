From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {documentation-highlighter,zsh-clipboard}: Remove dependency on Nix files
Date: Wed, 25 Jan 2023 02:08:30 +0000
Message-ID: <212336.rc1086139656@nixpkgs.nixlore.dev>
In-Reply-To: <212336.rc1084902974@nixpkgs.nixlore.dev>
References: <212336@nixpkgs.nixlore.dev> <212336.rc1084902974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212336#discussion_r1086139656
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-clipboard/default.nix b/pkgs/shells/zsh/zsh-clipboard/default.nix
> @@ -4,13 +4,13 @@ stdenv.mkDerivation rec {
>    pname = "zsh-clipboard";
>    version = "1.0";
>  
> -  src = ./.;
> +  dontUnpack = true;

It's already there further down, but `dontUnpack` is also needed.
