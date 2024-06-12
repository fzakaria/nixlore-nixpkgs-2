From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Wed, 12 Jun 2024 17:34:11 +0000
Message-ID: <109389.c2163574210@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-2163574210
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case people were wondering where the link-local address comes from:

> If dhcpcd failed to obtain a lease, it probes for a valid IPv4LL address (aka ZeroConf, aka APIPA). Once obtained it restarts the process of looking for a DHCP server to get a proper address. 


This is fallback behaviour of `dhcpcd`
