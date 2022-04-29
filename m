From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVimPlugin: add vimCommandCheckHook
Date: Fri, 29 Apr 2022 09:25:30 +0000
Message-ID: <170879.rc861638552@nixpkgs.nixlore.dev>
In-Reply-To: <170879@nixpkgs.nixlore.dev>
References: <170879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170879#discussion_r861638552
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -80,3 +80,6 @@ trim_trailing_whitespace = unset
>  
>  [pkgs/tools/misc/timidity/timidity.cfg]
>  trim_trailing_whitespace = unset
> +
> +[pkgs/applications/editors/vim/plugins/vim-command-check-hook.sh]
> +indent_style = unset

Can't this be done in the file? e.g.

https://github.com/NixOS/nixpkgs/blob/69e2ca68be5716e0873a99ce208d1e2635cad98e/nixos/tests/systemd-networkd-vrf.nix#L162-L164

https://github.com/editorconfig-checker/editorconfig-checker#excluding
