From: "slwst" <slwst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adi1090x-plymouth-themes: init at 2020-12-28
Date: Mon, 15 May 2023 12:56:10 +0000
Message-ID: <215693.c1547809466@nixpkgs.nixlore.dev>
In-Reply-To: <215693@nixpkgs.nixlore.dev>
References: <215693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215693#issuecomment-1547809466
X-GitHub-Login: slwst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Quantumplation Happy to help!  I just updated the [slwst/dotfiles](https://github.com/slwst/dotfiles) project to use the upstreamed `adi1090x-plymouth-themes` package.  Really all you need to do to use the themes is to configure plymouth as normal, then set `boot.plymouth.themePackages`  with the theme of your choosing.

Since the `adi1090x-plymouth-themes` package has quite a few themes in it, it defaults to a particular theme on install and allows this default to be overridden via selected_themes option.  Take a look at `hosts/shared/services/plymouth.nix` in the [slwst/dotfiles](https://github.com/slwst/dotfiles) repo for a usage example.  Take a look at `pkgs/data/themes/adi1090x-plymouth-themes/shas.nix` for a list of all possible theme names, and the original theme author's repo ( https://github.com/adi1090x/plymouth-themes ) for previews of them all.  

Good luck and feel free to ping me if you have any more questions!
