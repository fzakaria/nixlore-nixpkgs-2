From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Thu, 17 Dec 2020 18:40:53 +0000
Message-ID: <107057.rc545317058@nixpkgs.nixlore.dev>
In-Reply-To: <107057.rc545047339@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.rc545047339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r545317058
X-GitHub-Login: lucc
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

Sorry I don't understand the question because I know to little about nix. I assume that this will use `pkgs.nvimpager` so if you  use an overlay I think it should use your overlayed neovim (unless I understand overlays wrongly).

Or are you asking why I did not put `nvimpager` into the argument set of the package? If so: no reason, just ignorance to the benifits. (please enlighten me :)

What should be wrapped how?
