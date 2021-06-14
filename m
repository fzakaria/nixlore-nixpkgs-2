From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Mon, 14 Jun 2021 14:25:33 +0000
Message-ID: <106862.c860727986@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-860727986
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a DNS server may not be the system resolver, or there can be several DNS servers. For example, a wifi/LAN internet gateway can have both unbound and dnsmasq running, with dnsmasq using unbound as the upstream resolver. Maybe it is better to let the user define which DNS server to wait on.
