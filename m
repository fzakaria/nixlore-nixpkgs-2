From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Wed, 26 Jan 2022 14:20:10 +0000
Message-ID: <156858.c1022241645@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1022241645
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build nixos/tests/lightdm.nix
error: 
Failed assertions:
- X11 requires Polkit to be enabled (‘security.polkit.enable = true’).
(use '--show-trace' to show detailed location information)
```

I guess it would be sane to mkDefault enable polkit in `xserver.nix` then. :shrug:
