From: "aserowy" <aserowy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris and steam on unstable -> smpeg2-unstable-2017-10-18': No such file or directory
Date: Mon, 04 Apr 2022 06:08:15 +0000
Message-ID: <167137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167137
X-GitHub-Login: aserowy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My os flake (without changes) stopped wroking round about 8 days ago. I get the error "smpeg2-unstable-2017-10-18': No such file or directory". After removing steam and lutris, it is working again.

### Expected behavior

Installation of Lutris and Steam succeeds.

### Notify maintainers

@jagajaga 
@Chiiruno 

### Metadata

```console
06:56:30 ❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rc7i07hxpz6h2a892x7pyzm0z6pw4gs4-nix-info
copying path '/nix/store/rc7i07hxpz6h2a892x7pyzm0z6pw4gs4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.29, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre337103.581d2d6c9cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Kind regards
Alexander

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167137
