From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM: Plasma Wayland session starts on the same TTY
Date: Fri, 08 Jul 2022 14:52:35 +0000
Message-ID: <180727.c1179078018@nixpkgs.nixlore.dev>
In-Reply-To: <180727@nixpkgs.nixlore.dev>
References: <180727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180727#issuecomment-1179078018
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me they are both on tty2, but switching back and forth between ttys does not seem to cause any problems. Is this related to virtualization stuff?

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.8, NixOS, 22.11 (Raccoon), 22.11pre389487.18b14a254dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
