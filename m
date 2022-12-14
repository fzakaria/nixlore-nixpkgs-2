From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meld: shows "empty folder" for non-empty folders
Date: Wed, 14 Dec 2022 12:02:35 +0000
Message-ID: <206066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206066
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to compare two folders, it claims they are empty even though they are not - also after removing all file filters.

### Steps To Reproduce

```
$ rm -rf a b
mkdir a
echo "hello" > a/hello.txt
mkdir b
echo "hello again" > b/hello.txt
meld a b
```

### Expected behavior

Trees showing the differences

### Additional context

Comparing two files does work

### Screenshots

![out](https://user-images.githubusercontent.com/131856/207590240-5e796c2f-b7d6-46ce-9dc9-8a3276e1f89a.png)

### Notify maintainers

@jtojnar @mimame 

### Metadata


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11, NixOS, 23.05 (Stoat), 23.05.git.64e0bf055f9M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206066
