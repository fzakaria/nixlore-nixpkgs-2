From: "M-arcus" <M-arcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddy: Caddyfile input is not formatted
Date: Mon, 13 Feb 2023 11:04:09 +0000
Message-ID: <216149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216149
X-GitHub-Login: M-arcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Caddy fails building & starting, citing: 
`> Error: /nix/store/h97ybha4a6yryrpa1pcb9lgxyv6bad6w-Caddyfile:1: Caddyfile input is not formatted`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build and start caddy 

### Expected behavior
Build & Startup doesn't fail

### Screenshots
![image](https://user-images.githubusercontent.com/25648755/218440794-24095150-fe88-42e6-bb1a-a52d893748fe.png)

Content of the file 
![image](https://user-images.githubusercontent.com/25648755/218440918-fb6a2299-99b0-4046-a0fd-a32637155099.png)

### Additional context
Reverting to an older version works:
![image](https://user-images.githubusercontent.com/25648755/218441051-9b83c9c7-7147-49b2-814b-a3d7db1eee5a.png)

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/1dqwviwjk1ncjrqgnfk1gx67i6fg9xz2-DarwinTools-1
  /nix/store/cdg9xx3p8s2bl3gsfg0yycq6d5r6b0gb-nix-info
copying path '/nix/store/1dqwviwjk1ncjrqgnfk1gx67i6fg9xz2-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/cdg9xx3p8s2bl3gsfg0yycq6d5r6b0gb-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216149
