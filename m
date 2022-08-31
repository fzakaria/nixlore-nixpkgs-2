From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `command-not-found` flake support
Date: Wed, 31 Aug 2022 20:45:31 +0000
Message-ID: <187894.c1233403647@nixpkgs.nixlore.dev>
In-Reply-To: <187894@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894#issuecomment-1233403647
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's a `programs.sqlite` in the `nixos` derivation in the `/nix/store`:
```
$ find /nix/store -name "*programs.sqlite*"
/nix/store/k565v6sfj0zsgk2bbq78q4al1p42h2by-nixos/nixos/programs.sqlite
/nix/store/3rdxbj28rs7makm7x0nqy84insjd7g61-nixos-22.05.1257.cd90e773eae/nixos/programs.sqlite
/nix/store/6vxspq46i3afxav2mz5cll76sr442yrc-nixos-22.05/nixos/programs.sqlite
/nix/store/4mghfh8bnc42y9nj3b8hnm61v9430zfl-nixos-22.05/nixos/programs.sqlite
/nix/store/lfhp865kgxndj3npv9h464l51hn06y8r-unstable/unstable/programs.sqlite
/nix/store/h6avkd9470f4ss07lk1j4rz7659k61sy-unstable/unstable/programs.sqlite
```

Would it be possible to use this?
