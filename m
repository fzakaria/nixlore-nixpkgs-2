From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid nftables configuration flushes rulesets.
Date: Wed, 21 Dec 2022 20:11:16 +0000
Message-ID: <207058.c1362037590@nixpkgs.nixlore.dev>
In-Reply-To: <207058@nixpkgs.nixlore.dev>
References: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058#issuecomment-1362037590
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is that when using `rulesetFile`, NixOS does not keep track of changes in firewall rules, so the nftables service is not restarted automatically. Probably, did not encounter such a situation and did not mention it in the documentation.
