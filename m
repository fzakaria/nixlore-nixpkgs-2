From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:15:31 +0000
Message-ID: <146515.rc754675112@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754675112
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
> @@ -22,7 +22,7 @@ The first steps to all these are the same:
>  
>      ```ShellSession
>      $ curl -L https://nixos.org/nix/install | sh
> -    $ . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
> +    $ . $XDG_DATA_HOME/nix/profile/etc/profile.d/nix.sh # …or open a fresh shell

```suggestion
    $ . $XDG_STATE_HOME/nix/profile/etc/profile.d/nix.sh # …or open a fresh shell
```
