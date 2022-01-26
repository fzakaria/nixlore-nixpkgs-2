From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: init
Date: Wed, 26 Jan 2022 12:40:54 +0000
Message-ID: <156763.r863484386@nixpkgs.nixlore.dev>
In-Reply-To: <156763@nixpkgs.nixlore.dev>
References: <156763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156763#pullrequestreview-863484386
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think this small test is enough?

Maybe add something like [this](https://github.com/0xERR0R/blocky/blob/64c198529136b07dfa9146c4a545e9481f2e06e7/docs/config.yml#L18-L23):
```yml
customDNS:
  customTTL: 1h
  mapping:
    printer.lan: 192.168.178.3,2001:0db8:85a3:08d3:1319:8a2e:0370:7344
```

Then you could run `dig @127.0.0.1 printer.lan`, etc...
