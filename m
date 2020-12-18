From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lens: init at 3.6.7
Date: Fri, 18 Dec 2020 15:25:20 +0000
Message-ID: <101325.c748154616@nixpkgs.nixlore.dev>
In-Reply-To: <101325@nixpkgs.nixlore.dev>
References: <101325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101325#issuecomment-748154616
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit an error that might be the same as yours:
```
error: undefined variable 'lens' at /home/david/dotfiles/nixos/etc/nixos/configuration.nix:65:5
```
I think that's because the `nixos-unstable` channel has been backed up with a build problem since 9 days ago, before this PR was merged: https://status.nixos.org/

Looks like a fix is on its way though.
