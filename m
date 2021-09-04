From: "Riey" <Riey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing hyperlink in option search page
Date: Sat, 04 Sep 2021 06:58:20 +0000
Message-ID: <136659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136659
X-GitHub-Login: Riey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hyperlink created from `<link xlink:href/>` is missing in option search page

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make module option description with `<link>`

### Expected behavior

Hyperlink is works

### Screenshots

https://github.com/NixOS/nixpkgs/blob/110a2c9ebbf5d4a94486854f18a37a938cfacbbb/nixos/modules/tasks/filesystems/nfs.nix#L31-L37

https://search.nixos.org/options?channel=21.05&show=services.nfs.idmapd.settings&from=0&size=50&sort=relevance&type=packages&query=nfs

![20210904154922](https://user-images.githubusercontent.com/14910534/132085668-280d5681-0701-494b-8968-1da9e0b71285.png)

### Additional context

### Notify maintainers

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/fs4mvc0f27vhf4jv6hy54vmj7m7m8lqb-nix-info
copying path '/nix/store/fs4mvc0f27vhf4jv6hy54vmj7m7m8lqb-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.61, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136659
