From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-powerlevel10k: add longdescription
Date: Sun, 09 Jul 2023 15:44:44 +0000
Message-ID: <242124.rc1257503978@nixpkgs.nixlore.dev>
In-Reply-To: <242124.rc1257497721@nixpkgs.nixlore.dev>
References: <242124@nixpkgs.nixlore.dev> <242124.rc1257497721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242124#discussion_r1257503978
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-powerlevel9k/default.nix b/pkgs/shells/zsh/zsh-powerlevel9k/default.nix
> @@ -21,6 +18,10 @@ stdenv.mkDerivation {
>  
>    meta = {
>      description = "A beautiful theme for zsh";
> +    longDescription = ''
> +      To make use of this derivation, use
> +      `programs.zsh.promptInit = "source ''${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";`

Yeah you are right, I'm sorry #242494 fixes it.
