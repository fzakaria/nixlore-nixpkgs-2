From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No vimPlugins on unstable channel?
Date: Sun, 06 Jun 2021 03:36:48 +0000
Message-ID: <125898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125898
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi,

I just did a fresh installation of 21.05. After installation I switched to both `nixos-unstable` and `nixpkgs-unstable`. After `nixos-rebuild switch` I went into my NeoVim but got an error saying it could not find `gruvbox`. So I did a search and just realized that the entire `vimPlugins` is not available on [unstable](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=vimPlugins) at all? Could someone please help?


### Steps to reproduce



## Technical details

```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev
copying path '/nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.11pre293730.1ca6b0a0cc3 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre293730.1ca6b0a0cc3, nixpkgs-21.11pre293858.141b2b111d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125898
