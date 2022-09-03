From: "aikrahguzar" <aikrahguzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sage docs don't have a complete index
Date: Sat, 03 Sep 2022 14:15:27 +0000
Message-ID: <189607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189607
X-GitHub-Login: aikrahguzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have installed sage thorough the nix package manager and it is the only thing I use nix for so it is entirely possible I am doing something stupid and wrong.

I have the latest from here build https://hydra.nixos.org/build/189042799

When I try to get to the index for all entries which is located `/nix/store/r77k14kq9iw92w32bd9sny7d98dbrq32-sagedoc-9.6/share/doc/sage/html/en/reference/genindex-all.html` on my computer, I get a page with very few entries (see the screenshot) below
![Screenshot 2022-09-03 at 16-02-51 Index — Reference Manual](https://user-images.githubusercontent.com/88336724/188273974-db8b4957-214e-4e91-8ea8-0152965fee47.png)

While I expect something more like https://doc.sagemath.org/html/en/reference/genindex-all.html

### Steps To Reproduce
Compare /nix/store/r77k14kq9iw92w32bd9sny7d98dbrq32-sagedoc-9.6/share/doc/sage/html/en/reference/genindex-all.html and https://doc.sagemath.org/html/en/reference/genindex-all.html

### Expected behavior
A full fledged index.


### Additional context
I want to use `dash2doc` to generate a docset which I can then search following the answer here https://ask.sagemath.org/question/42435/offline-docset-for-sagemath/. I can build a docset after copying the reference directory to somewhere I have write access to. However when I try to search there are almost no results and I think this might be responsible. 

### Notify maintainers
@timokau 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.2-1-default, openSUSE Tumbleweed, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixpkgs"`
 - channels(rahguzar): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189607
