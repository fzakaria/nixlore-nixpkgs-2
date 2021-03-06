From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox don't open certain URLs when reopening
Date: Sat, 06 Mar 2021 16:19:17 +0000
Message-ID: <115266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115266
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i close firefox and open it again, it should recover the last session. That's how i configured it.

But not all URLs are loaded again.

![Screenshot from 2021-03-06 16-20-07](https://user-images.githubusercontent.com/91113/110213135-0c86e900-7e9f-11eb-9edb-9150fe62a71d.png)

Look at the "New Tab" with the cookie icon. That tab should load https://orteil.dashnet.org/cookieclicker/ but it's just an empty tab after i opened the browser. It happens quiet often with this URL.

The second "New Tab" in the background had the URL https://github.com/NixOS/nixos-search/blob/main/import-scripts/import_scripts/packages-config.nix#L41

Maybe it's an upstream issue?

**To Reproduce**
Steps to reproduce the behavior:

I'm not sure how to reproduce it, but it happens quiet often.

Maybe in the situation where RAM+SWAP are full and firefox crashes, these tabs are not saved correctly, because they have heavy javascript activity.

I couldn't reproduce it by just opening and closing the browser. Even killing it didn't lead to issues.

**Expected behavior**
All firefox tabs are restored

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@lovesegfault 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.1, NixOS, 21.05pre273435.0aeba64fb26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre273435.0aeba64fb26, nixos-hardware, nixos-unstable-21.05pre273435.0aeba64fb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Firefox 85.0.2

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115266
