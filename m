From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: Wayland applications don't follow GTK theme
Date: Fri, 02 Dec 2022 15:57:50 +0000
Message-ID: <180720.c1335460589@nixpkgs.nixlore.dev>
In-Reply-To: <180720@nixpkgs.nixlore.dev>
References: <180720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180720#issuecomment-1335460589
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
programs.dconf.enable = true;
```

in `configuration.nix`, but this only applies to NixOS (and not Fedora).
