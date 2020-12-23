From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.1 -> 247.2
Date: Wed, 23 Dec 2020 21:08:56 +0000
Message-ID: <107067.c750474991@nixpkgs.nixlore.dev>
In-Reply-To: <107067@nixpkgs.nixlore.dev>
References: <107067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-750474991
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue now after the recent staging merge / systemd update.
`resolvectl` says: `Protocols: +LLMNR +mDNS -DNSOverTLS DNSSEC=no/unsupported`
So I think its not using `DNSOverTLS`..
