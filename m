From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.8 installation not detecting other installed gr-packages
Date: Sun, 26 Sep 2021 12:38:21 +0000
Message-ID: <139334.c927299523@nixpkgs.nixlore.dev>
In-Reply-To: <139334@nixpkgs.nixlore.dev>
References: <139334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139334#issuecomment-927299523
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running:
>
> ```
> nix-env -f'<nixpkgs>' -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }' -iA nixpkgs.gnuradio3_8 nixpkgs.gnuradio3_8.pkgs.limesdr
> ```
>
> Results in a error about the override attribute.

I'm not sure how to further help with `nix-env`. I don't use it at all and [it can't be tested](https://nixos.wiki/wiki/Nix_command/profile#Switching_between_nix-env_and_nix_profile) when unstable nix' profiles are enabled..

Anyway, it seems to me that the wrapper works as expected, so I'll close this issue with your permission @dbusan . Feel free to ask for more help here or in the forums.
