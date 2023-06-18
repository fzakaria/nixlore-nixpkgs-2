From: "nektro" <nektro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: unusable
Date: Sun, 18 Jun 2023 19:09:39 +0000
Message-ID: <238204.c1596239660@nixpkgs.nixlore.dev>
In-Reply-To: <238204@nixpkgs.nixlore.dev>
References: <238204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238204#issuecomment-1596239660
X-GitHub-Login: nektro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell-unstable` is

```
nix-shell-unstable() {
  nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz $@
}
```

i have no idea where `nix-shell-master` is being referenced from, i dont define that
