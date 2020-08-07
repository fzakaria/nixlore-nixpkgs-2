From: "jcs090218" <jcs090218@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parted: error while loading shared libraries
Date: Fri, 07 Aug 2020 04:38:39 +0000
Message-ID: <94844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94844
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

While I am trying to install NixOS and following the install manual with the command `parted` (the very first command) then I got the following error.

```
parted: error while loading shared libraries: /nix/store/rmc7nwnzcbzbrah6ma9xfi26jpzrhx9s-readline-6.3p08/lib/libreadline.so.6: cannot read file data: Input/Output error
```

**To Reproduce**

1. I am using `rufus` to boot with an USB on to my old Vaio laptop.
2. Start Konsole and enter command `parted`.

**Additional context**
Just cannot install NixOS properly. 😕

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94844
