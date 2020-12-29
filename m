From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polkit apparently taking 11.15 GB in the store
Date: Tue, 29 Dec 2020 21:52:46 +0000
Message-ID: <107915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107915
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I noticed, after running out of space, that within the last week or so, the size of my nix store has more than doubled. I've tried removing everything from profile, all result links, and ran garbage collection several times but it didn't do much. I stumbled on `nix-du` and found that, according to the output, the polkit package is using 11.15 GB of space on disk. Seeing as I can't really remove it, since everything depends on it, I was wondering if there might be a way to further debug or diagnose this to get the size under control.

**To Reproduce**
Unfortunately, I have no idea how this occurred.

**Expected behavior**
It should take a reasonable amount of space for what it contains

**Screenshots**
clip from the `nix-du` output:
![12 29 20_02 46 42_PM](https://user-images.githubusercontent.com/34083928/103316197-fcf1ac80-49e4-11eb-8165-1ada07778857.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@worldofpeace

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.20201228.5adafbe (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - nixpkgs: `/nix/store/qzv8mdddhgs6w55bbi7pmbv5iamvnkqm-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: polkit
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107915
