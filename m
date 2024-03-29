From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: fix environment.profiles using parameter expansion
Date: Fri, 29 Mar 2024 20:25:37 +0000
Message-ID: <260764.c2027703723@nixpkgs.nixlore.dev>
In-Reply-To: <260764@nixpkgs.nixlore.dev>
References: <260764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260764#issuecomment-2027703723
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-profile#profiles
> 
> Manual says profiles should be plural:
> 
> ```
> $XDG_STATE_HOME/nix/profiles for regular users
> ```
> 
> I only have a $XDG_STATE_HOME/nix/profiles is there a $XDG_STATE_HOME/nix/profile that I am missing?

This PR is related to the next section in the manual, [User profile link](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-profile#user-profile-link).
It says that this directory will only be present if [use-xdg-base-directories](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-use-xdg-base-directories) is set to true.
