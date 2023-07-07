From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-powerlevel10k: add longdescription
Date: Fri, 07 Jul 2023 20:25:03 +0000
Message-ID: <242124.rc1256428251@nixpkgs.nixlore.dev>
In-Reply-To: <242124.patch.8a9bee4cedb5@nixpkgs.nixlore.dev>
References: <242124@nixpkgs.nixlore.dev> <242124.patch.8a9bee4cedb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242124#discussion_r1256428251
X-GitHub-Login: pennae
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

```suggestion
      `programs.zsh.promptInit = "source ''${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";`
```
