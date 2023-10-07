From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: Use attrs instead of plain text config
Date: Sat, 07 Oct 2023 08:12:12 +0000
Message-ID: <196837.c1751646327@nixpkgs.nixlore.dev>
In-Reply-To: <196837@nixpkgs.nixlore.dev>
References: <196837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196837#issuecomment-1751646327
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KoviRobi Sorry to bother you. But how to express the following config after removing `extraConfig`?
```
interface=lo
interface=eth0

address=/example-site.private/10.128.0.1
address=/example-service.private/10.128.0.2
```
> According to the [dnsmasq/dnsmasq.conf.example](https://github.com/imp/dnsmasq/blob/770bce967cfc9967273d0acfb3ea018fb7b17522/dnsmasq.conf.example#L112), above content is a valid config.
