From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password/_1password-gui ssh key support on NixOs (Gnome). 22.11
Date: Sat, 01 Feb 2025 11:43:08 +0000
Message-ID: <222991.c2628919045@nixpkgs.nixlore.dev>
In-Reply-To: <222991@nixpkgs.nixlore.dev>
References: <222991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222991#issuecomment-2628919045
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The keyring is missing?

```

        "1Password-KeyringHelper" = {
          source = "${package}/share/1password/1Password-KeyringHelper";
          owner = "root";
          group = "onepassword";
          setuid = true;
          setgid = true;
        };
```

See historical diff https://github.com/NixOS/nixpkgs/blob/6e6558711ffe0f41b58e68518e4deb3c39d464eb/nixos/modules/programs/_1password-gui.nix
