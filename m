From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder broken on 21.11
Date: Thu, 05 May 2022 14:57:55 +0000
Message-ID: <171613.c1118659583@nixpkgs.nixlore.dev>
In-Reply-To: <171613@nixpkgs.nixlore.dev>
References: <171613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171613#issuecomment-1118659583
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replicated: 
```bash
$ nix-shell -p spyder -I nixpkgs=channel:nixos-21.11
unpacking 'https://nixos.org/channels/nixos-21.11/nixexprs.tar.xz'...
error: python-language-server-0.36.2 not supported for interpreter python3.9
(use '--show-trace' to show detailed location information)
```

Will try to look into when I get a chance.

EDIT: replicated on nixpkgs-unstable too.
```
unpacking 'https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz'...
error: python-language-server-0.36.2 not supported for interpreter python3.9
(use '--show-trace' to show detailed location information)
```
