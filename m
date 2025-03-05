From: "afifurrohman-id" <afifurrohman-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Wed, 05 Mar 2025 11:23:41 +0000
Message-ID: <180175.c2700634816@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2700634816
X-GitHub-Login: afifurrohman-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are the only current workaround is?:
> > # /etc/nixos/configuration.nix
> > systemd.network.wait-online.enable = false;
> 
> It's actually
> 
> > systemd.services.NetworkManager-wait-online.enable
> 
> anythign other than that would fail.

I use stable version `24.11` then why it's works?

https://search.nixos.org/options?channel=24.11&show=systemd.network.wait-online.enable&from=0&size=50&sort=relevance&type=packages&query=systemd.network.wait-online.enable
