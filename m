From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme` security hardening breaks IPv6 resolvers
Date: Sun, 27 Aug 2023 00:26:04 +0000
Message-ID: <251502.c1694531258@nixpkgs.nixlore.dev>
In-Reply-To: <251502@nixpkgs.nixlore.dev>
References: <251502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251502#issuecomment-1694531258
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `security.acme` inside a NixOS container and using `services.rdnssd` to populate the nameserver in resolvconf. The resolver itself is `dnsmasq` with `bind` behind it, but they're running on a different machine.
