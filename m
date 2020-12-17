From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Thu, 17 Dec 2020 22:13:49 +0000
Message-ID: <107057.rc545437866@nixpkgs.nixlore.dev>
In-Reply-To: <107057.rc545047339@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.rc545047339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r545437866
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1xy5387szfw0bp8dr7d4z33wd4xva7q219rvz8gc0vvv1vsy73va";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    ncurses # for tput
> +    neovim

I don't think that's necessary: we don't even compile something here so rebuilds are cheap.
