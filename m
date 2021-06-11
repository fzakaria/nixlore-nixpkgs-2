From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] whitesur-icon-theme: init at 2021-05-20
Date: Fri, 11 Jun 2021 05:07:16 +0000
Message-ID: <126491.rc649692955@nixpkgs.nixlore.dev>
In-Reply-To: <126491.rc649435573@nixpkgs.nixlore.dev>
References: <126491@nixpkgs.nixlore.dev> <126491.rc649435573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126491#discussion_r649692955
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    mkdir -p $out/share/icons/WhiteSur-dark/status
> +    cp -r ./{COPYING,AUTHORS}                                                   $out/share/icons/WhiteSur-dark
> +    cp -r src/index.theme                                                       $out/share/icons/WhiteSur-dark
> +    cp -r src/{actions,animations,apps,categories,devices,emblems,mimes,places} $out/share/icons/WhiteSur-dark
> +    cp -r src/status/{16,22,24,32,symbolic}                                     $out/share/icons/WhiteSur-dark/status
> +    cp -r links/{actions,apps,categories,devices,emblems,mimes,places,status}   $out/share/icons/WhiteSur-dark
> +
> +    # Change icon color for dark theme

I was not able to output the default colors (bright + dark) from the installation script and therefore followed the installation script to make the icon theme work with one of the two choices. 

Judging between dark vs bright colors, I concluded that dark colors was more fit compared to brighter colors even though the change is not as big as one would think.

This change is reversible and if you desire for the dark colors to be replaced with default brighter once, then that shall be the color of the icons in this package.
