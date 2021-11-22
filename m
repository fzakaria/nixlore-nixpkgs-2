From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:20:11 +0000
Message-ID: <146515.rc754677608@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754677608
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-git-prompt/default.nix b/pkgs/shells/zsh/zsh-git-prompt/default.nix
> @@ -14,7 +14,7 @@
>  #
>  # Or if installed locally:
>  #
> -#   source ~/.nix-profile/share/zsh-git-prompt/zshrc.sh
> +#   source $XDG_DATA_HOME/nix/profile/share/zsh-git-prompt/zshrc.sh

```suggestion
#   source $XDG_STATE_HOME/nix/profile/share/zsh-git-prompt/zshrc.sh
```
