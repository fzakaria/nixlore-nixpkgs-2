From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: services.tailscale.loginServer && services.tailscale.preAuthKey && systemd.services.tailscale-autoconnect
Date: Mon, 05 Dec 2022 13:15:48 +0000
Message-ID: <204622.c1337320859@nixpkgs.nixlore.dev>
In-Reply-To: <204622@nixpkgs.nixlore.dev>
References: <204622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204622#issuecomment-1337320859
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xe might also be interested in this (author of https://tailscale.com/blog/nixos-minecraft/, which is where I copied my first iteration of this).

I think the extra flags option is needed, at least for me to find this useful ([my version](https://github.com/kradalby/dotfiles/blob/master/common/funcs/tailscale.nix#L56-L84)).

Maybe changing the `sleep 2` to something that runs a loop on `$status = "Running"` with a timeout instead to make it a bit more robust/not depend on timing?
