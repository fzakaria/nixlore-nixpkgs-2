From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] env-lscolors: init at unstable-2021-07-27
Date: Mon, 29 Aug 2022 23:50:24 +0000
Message-ID: <148145.rc957881581@nixpkgs.nixlore.dev>
In-Reply-To: <148145.rc870741233@nixpkgs.nixlore.dev>
References: <148145@nixpkgs.nixlore.dev> <148145.rc870741233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148145#discussion_r957881581
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/env-lscolors/default.nix b/pkgs/tools/misc/env-lscolors/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # where to put result.
> +  #
> +  # Dircolors can output scripts source-able by different shells, but
> +  # including them all is redundant and wastes output size; blessing one
> +  # particular shell will make users of rest unhappy.
> +  #
> +  # Here is compromise: value of the variable is put into file, and user is
> +  # expected to do something like LS_COLORS=$(cat ...). This is also

@SuperSandro2000 Are we missing anything?
