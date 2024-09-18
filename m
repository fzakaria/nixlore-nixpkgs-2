From: "neverbot" <neverbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo nixos-rebuild edit` doesn't use default editor
Date: Wed, 18 Sep 2024 13:38:09 +0000
Message-ID: <232558.c2358499068@nixpkgs.nixlore.dev>
In-Reply-To: <232558@nixpkgs.nixlore.dev>
References: <232558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232558#issuecomment-2358499068
X-GitHub-Login: neverbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nixos.wiki/wiki/NixOS_configuration_editors
> 
> I guess this helps you edit `/etc/nixos/configuration.nix` in editor of your choice. worked for me.

Just to point it out for other future readers: this is not a solution, the issue is related to how to change the default editor when you use `sudo nixos-rebuild edit`, not how to use an alternative one.
