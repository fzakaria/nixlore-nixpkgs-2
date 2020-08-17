From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network manager plugins (iodine/vpnc) without gnome
Date: Mon, 17 Aug 2020 08:49:35 +0000
Message-ID: <92838.c674750207@nixpkgs.nixlore.dev>
In-Reply-To: <92838@nixpkgs.nixlore.dev>
References: <92838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92838#issuecomment-674750207
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dguibert this seems interesting but I'm not sure I get the motivation or what this does.

This patch allows to compile these plugins when setting in your `configuration.nix`
```nix
environment.noXlibs = true
```
