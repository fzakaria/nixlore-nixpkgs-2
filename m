From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Mon, 08 Nov 2021 03:56:38 +0000
Message-ID: <129432.c962788417@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-962788417
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been seeing this:
```
Oct 29 09:20:35 tframe systemd-udevd[1214]: /nix/store/27855idyr8dkmh0xrzg7jln7a3fa7viy-systemd-249.4/lib/udev/rules.d/50-udev-default.rules:42 Unknown group 'sgx', ignoring
```
Is this related? Should there be a users.groups.sgx.gid?

Due to https://github.com/systemd/systemd-stable/commit/c9c4899f4444d9586e541b5e72597a37f949433a
