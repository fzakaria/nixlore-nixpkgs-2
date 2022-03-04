From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Fri, 04 Mar 2022 14:12:49 +0000
Message-ID: <161788.rc819602942@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc815828294@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc815828294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r819602942
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    cp -r config/* $out/share/calamares/
> +    cp -r branding $out/share/calamares/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Calamares modules for NixOS";
> +    license = with licenses; [ gpl3Plus bsd2 ];
> +    platforms = platforms.linux;

Yes, in https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix.
