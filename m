From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing fails to start when using different user
Date: Fri, 11 Sep 2020 12:05:23 +0000
Message-ID: <97389.c691053918@nixpkgs.nixlore.dev>
In-Reply-To: <97389@nixpkgs.nixlore.dev>
References: <97389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97389#issuecomment-691053918
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error seems to be related to the permissions of the default home folder `/var/lib/syncthing`. Why are you interested in running it as yourself? I got along by adding my self to the `syncthing` group and other permissions. E.g:

- https://gitlab.com/doronbehar/nixos-configs/blob/c7ec9c892da4ff85f297b2fcfc82b51de787a93e/backups.nix#L106-128
- https://gitlab.com/doronbehar/nixos-configs/blob/c7ec9c892da4ff85f297b2fcfc82b51de787a93e/transmission.nix#L45-69
