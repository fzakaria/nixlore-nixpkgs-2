From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Fri, 29 Apr 2022 03:16:17 +0000
Message-ID: <170726.c1112839295@nixpkgs.nixlore.dev>
In-Reply-To: <170726@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#issuecomment-1112839295
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new versions seems to try to setup a tunnel through network manager. I do use network manager and I have a plus account for protonvpn but I cannot get this to work. That said I do have a semi-special configuration of network manager since it's the only way I've been able reliably avoid DNS leaks while also being able to use dns-over-tls via systemd-resolved:
https://github.com/nrdxp/nrdos/blob/master/profiles/network/networkmanager/default.nix#L4-L8

So perhaps these config values are just causing a problem with the DNS? In any case it hangs when trying to connect. FWIW, the GUI does the same since it uses the same nm lib it seems.
