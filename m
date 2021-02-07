From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia failed to build for linux-5.10.11
Date: Sun, 07 Feb 2021 00:44:25 +0000
Message-ID: <111727.c774567480@nixpkgs.nixlore.dev>
In-Reply-To: <111727@nixpkgs.nixlore.dev>
References: <111727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111727#issuecomment-774567480
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@boyd8444

in my config I have reference to unstable channel
```
let
  unstable = import <unstable> {
    config.allowUnfree = true;
  };
in
```
and unstable channel added too
```
sudo nix-channel --list
home-manager https://github.com/rycee/home-manager/archive/release-20.09.tar.gz
nixos https://nixos.org/channels/nixos-20.09
unstable https://nixos.org/channels/nixos-unstable
```
For reference ou can see my configuration.nix
https://github.com/mudrii/nixlenovodot/blob/master/configuration.nix
