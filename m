From: "ajkavanagh" <ajkavanagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add keymap support
Date: Thu, 19 May 2022 21:26:38 +0000
Message-ID: <168600.c1132222059@nixpkgs.nixlore.dev>
In-Reply-To: <168600@nixpkgs.nixlore.dev>
References: <168600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168600#issuecomment-1132222059
X-GitHub-Login: ajkavanagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason why this patch may be causing an issue with setting `console.keyMap = "uk";` in the `configuration.nix`?  I'm new to NixOS (trying installation on framework) and using unstable (which is probably a mistake), but I can't get nixos-rebuild to take the option.  Error is:
```
error: The option `console.keyMap` is defined multiple times.

Definition values:
- In `...configuration.nix`: "uk"
- In `...config/console.nix`: <deriviation ....>
```
e.g. 'it' seems to think that that console.nix is setting `console.keyMap`?
