From: "slg-developer" <slg-developer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mozillavpn doesn't connect
Date: Tue, 21 Feb 2023 06:26:51 +0000
Message-ID: <181648.c1437922421@nixpkgs.nixlore.dev>
In-Reply-To: <181648@nixpkgs.nixlore.dev>
References: <181648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181648#issuecomment-1437922421
X-GitHub-Login: slg-developer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it's a firewall issue, @andersk .  With the firewall enabled (networking.firewall.enable = true;) I can login to Mozilla VPN and connect to a vpn server just fine.  After that, I can't access any webpages.  If I disable the firewall (networking.firewall.enable = false;), I can connect to VPN and then access nixos.wiki or whatever else, no problem.  Is it possible to add a .openFirewall option for mozillavpn like some other services have?

In the meantime, how can I make a firewall rule that allows mozillavpn traffic through?  [This mozilla support page](https://support.mozilla.org/en-US/questions/1348423) says, "Both the server and the client select their ports randomly from within a rather broad range."  Then it say to check Wireguard, but opening port 51820 didn't solve the issue.
