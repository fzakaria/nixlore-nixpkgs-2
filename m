From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons missing from Inkscape
Date: Tue, 28 Jul 2020 21:49:31 +0000
Message-ID: <94080.c665301342@nixpkgs.nixlore.dev>
In-Reply-To: <94080@nixpkgs.nixlore.dev>
References: <94080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94080#issuecomment-665301342
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Inkscape 0.92.5 (2060ec1f9f, 2020-04-08)

Oh, I vaguely recall having this same icon problem. I think it was fixed by globally installing an icon theme. A bad, unclean solution. But maybe this anecdote could help with debugging.

```
$ history 1203 | head
 1203  nix-shell -p inkscape
 1204  nix-env -iA nixos.gnome3.adwaita-icon-theme
```

Side note: shell history ftw!
