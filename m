From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.09 channel advances before thunderbird is built
Date: Mon, 23 Nov 2020 16:16:04 +0000
Message-ID: <104678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104678
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Often when rebuilding 20.09 systems, it downloads the Thunderbird source and compiles it, which takes a lot of time. Since this is a common package, shouldn't the channel advance only when binary substitutes are available?

I've seen this happen with libreoffice as well, though not recently.

Is my channel configuration correct?
```
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-20.09
```

The affected package is `pkgs.thunderbird`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104678
