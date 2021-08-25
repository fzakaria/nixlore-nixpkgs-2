From: "sevenautumns" <sevenautumns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xow: libusb buggy
Date: Wed, 25 Aug 2021 14:54:37 +0000
Message-ID: <135678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135678
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: xow

###### Notify maintainers

maintainers: @jansol

###### Note for maintainers

Xow itself is not out-of-date, but the used libusb is known to be buggy.  
There are multiple reports of high cpu usage which can be fixed by using the latest libusb:  
- https://github.com/medusalix/xow/issues/141
- https://github.com/medusalix/xow/issues/159
- https://github.com/medusalix/xow/issues/169
- https://github.com/medusalix/xow/issues/181

I was able to use the official [libusb](https://github.com/libusb/libusb) repo within a flake for circumventing the CPU issue 
https://github.com/Steav005/xow/commit/5e469a3269f06718a8b0cf172ceebea814df28ff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135678
