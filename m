From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubeswitch pkg missing the script that makes it work
Date: Tue, 19 Dec 2023 15:35:46 +0000
Message-ID: <237886.c1862995528@nixpkgs.nixlore.dev>
In-Reply-To: <237886@nixpkgs.nixlore.dev>
References: <237886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237886#issuecomment-1862995528
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>       flake.overlays.default = final: prev: with prev; {
>         kubeswitch = kubeswitch.overrideAttrs (o: rec {
>           postInstall = ''
>             mv $out/bin/main $out/bin/switcher
>           '';
>         });
>       };
> ```
> 
> This will help fix it.

I did not test, but thanks.

@sandangel are you willing to do fix it?
