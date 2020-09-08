From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shadowsocks service: support plugins
Date: Tue, 08 Sep 2020 12:59:44 +0000
Message-ID: <96127.c688849348@nixpkgs.nixlore.dev>
In-Reply-To: <96127@nixpkgs.nixlore.dev>
References: <96127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96127#issuecomment-688849348
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-Up: It looks like this breaks the default `shadowsocks.enable = true` setup:

```
error: The option value `systemd.services.shadowsocks-libev.path.[definition 1-entry 2]' in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/networking/shadowsocks.nix' is not of type `package or string'.
```
