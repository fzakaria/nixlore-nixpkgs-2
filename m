From: "futu2" <futu2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium doesn't work
Date: Wed, 04 Oct 2023 15:34:51 +0000
Message-ID: <258836.c1747143069@nixpkgs.nixlore.dev>
In-Reply-To: <258836@nixpkgs.nixlore.dev>
References: <258836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258836#issuecomment-1747143069
X-GitHub-Login: futu2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any gpu info?
It seems a common problem for electron app.
https://nixos.wiki/wiki/Wayland
```nix
environment.sessionVariables.NIXOS_OZONE_WL = "1";
```
It works for me
