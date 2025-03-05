From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Wed, 05 Mar 2025 10:46:39 +0000
Message-ID: <180175.c2700546363@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2700546363
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the only current workaround is?:
> 
> # /etc/nixos/configuration.nix
> systemd.network.wait-online.enable = false;

It's actually

>systemd.services.NetworkManager-wait-online.enable 

anythign other than that would fail.
