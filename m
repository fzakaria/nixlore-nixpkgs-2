From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: NetworkManager module pulls plugins, whilst default documentation does not describe that
Date: Mon, 12 Feb 2024 18:15:45 +0000
Message-ID: <216952.c1939285031@nixpkgs.nixlore.dev>
In-Reply-To: <216952@nixpkgs.nixlore.dev>
References: <216952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216952#issuecomment-1939285031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description specifies:

> Some plug-ins are enabled by the NetworkManager module by default.

Maybe we should emphasize a bit more that it is the module, which enables them, not the option.

Or maybe just remove the default.

See also the following discussion for explanation: https://discourse.nixos.org/t/networkmanager-plugins-installed-by-default/39682/8?u=jtojnar
