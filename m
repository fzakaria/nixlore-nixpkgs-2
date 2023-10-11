From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty-0.30.1/lib/kitty/terminfo: command not found
Date: Wed, 11 Oct 2023 12:24:53 +0000
Message-ID: <260427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260427
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since upgrading from 0.28.1 to 0.30.1 i get this error when invoking sudo. With 0.28.1 and other terminal emulators everthing works as expected.

```
~  sudo -i                                                                                                                                      
doas (sperber@nixos) password:
doas: TERMINFO=/nix/store/444jzask4nm2i9vgih417mnfwlzzvd9i-kitty-0.30.1/lib/kitty/terminfo: command not found
```

### Notify maintainers

@tex @rvolosatovs @Luflosi @adamcstephens 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

This yields no output. I am on NixOS 23.05.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260427
