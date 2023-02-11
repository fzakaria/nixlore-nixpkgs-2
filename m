From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: add IPv6rs option
Date: Sat, 11 Feb 2023 19:21:54 +0000
Message-ID: <215493.c1426858416@nixpkgs.nixlore.dev>
In-Reply-To: <215493@nixpkgs.nixlore.dev>
References: <215493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215493#issuecomment-1426858416
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where does this recipe save the dhcpcd.conf file to? Is there a way to see what is getting generated?

```
systemctl cat dhcpcd | grep "config"
```
