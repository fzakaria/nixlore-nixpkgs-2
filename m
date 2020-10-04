From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] sawfish: fix build by replacing gdk-pixbuf with gdk-pixbuf-xlib
Date: Sun, 04 Oct 2020 13:29:48 +0000
Message-ID: <99537.r501623801@nixpkgs.nixlore.dev>
In-Reply-To: <99537@nixpkgs.nixlore.dev>
References: <99537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99537#pullrequestreview-501623801
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds sucessfully on nixos 20.03. i don't know how i'm supposed to use it, but i guess this is fine?

```
[nix-shell:~/.cache/nixpkgs-review/pr-99537]$ sawfish
A window manager is already running but --replace was not given.

[nix-shell:~/.cache/nixpkgs-review/pr-99537]$ which sawfish
/nix/store/lx5rj0z80dn3vwvy904h34w6cfg7xp2j-sawfish-1.12.90/bin/sawfish

[nix-shell:~/.cache/nixpkgs-review/pr-99537]$ ls /nix/store/lx5rj0z80dn3vwvy904h34w6cfg7xp2j-sawfish-1.12.90/bin/
sawfish  sawfish-about  sawfish-client  sawfish-config  sawfish-kde4-session  sawfish-kde5-session  sawfish-lumina-session  sawfish-mate-session  sawfish-xfce-session

[nix-shell:~/.cache/nixpkgs-review/pr-99537]$ sawfish-about
/nix/store/lx5rj0z80dn3vwvy904h34w6cfg7xp2j-sawfish-1.12.90/bin/.sawfish-about-wrapped: line 2: exec: rep: not found

[nix-shell:~/.cache/nixpkgs-review/pr-99537]$ sawfish-client
/nix/store/lx5rj0z80dn3vwvy904h34w6cfg7xp2j-sawfish-1.12.90/bin/.sawfish-client-wrapped: line 2: exec: rep: not found

[nix-shell:~/.cache/nixpkgs-review/pr-99537]$ sawfish-config
/nix/store/lx5rj0z80dn3vwvy904h34w6cfg7xp2j-sawfish-1.12.90/bin/.sawfish-config-wrapped: line 8: exec: rep: not found

[nix-shell:~/.cache/nixpkgs-review/pr-99537]$ sawfish-xfce-session
A window manager is already running but --replace was not given.
/nix/store/lx5rj0z80dn3vwvy904h34w6cfg7xp2j-sawfish-1.12.90/bin/sawfish-xfce-session: line 11: exec: startxfce4: not found

[nix-shell:~/.cache/nixpkgs-review/pr-99537]$ sawfish-mate-session
A window manager is already running but --replace was not given.
/nix/store/lx5rj0z80dn3vwvy904h34w6cfg7xp2j-sawfish-1.12.90/bin/sawfish-mate-session: line 11: exec: mate-session: not found
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
