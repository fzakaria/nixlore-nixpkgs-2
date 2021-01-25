From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fzf-tab: init at 2021-01-24
Date: Mon, 25 Jan 2021 00:16:44 +0000
Message-ID: <110694.rc563407969@nixpkgs.nixlore.dev>
In-Reply-To: <110694.patch.40c3d50634ed@nixpkgs.nixlore.dev>
References: <110694@nixpkgs.nixlore.dev> <110694.patch.40c3d50634ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110694#discussion_r563407969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fzf-tab/default.nix b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, lib, fetchFromGitHub, ncurses }:
> +
> +let
> +     INSTALL_PATH="${placeholder "out"}/share/fzf-tab";

```suggestion
  INSTALL_PATH="${placeholder "out"}/share/fzf-tab";
```
