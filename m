From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-powerlevel10k: add longdescription
Date: Fri, 07 Jul 2023 20:28:59 +0000
Message-ID: <242124.rc1256433649@nixpkgs.nixlore.dev>
In-Reply-To: <242124.rc1256428251@nixpkgs.nixlore.dev>
References: <242124@nixpkgs.nixlore.dev> <242124.rc1256428251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242124#discussion_r1256433649
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
> @@ -49,6 +47,10 @@ stdenv.mkDerivation rec {
>    meta = {
>      changelog = "https://github.com/romkatv/powerlevel10k/releases/tag/v${version}";
>      description = "A fast reimplementation of Powerlevel9k ZSH theme";
> +    longDescription = ''
> +      To make use of this derivation, use
> +      `programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";`

Ah well should have been obvious that I have to escape this :see_no_evil:
