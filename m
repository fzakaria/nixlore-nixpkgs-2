From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use xrdp with pantheon desktop?
Date: Mon, 07 Sep 2020 13:33:24 +0000
Message-ID: <97358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97358
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When connecting to the xrdp server with Remmina, i only get a black screen and this error.

![Screenshot from 2020-09-07 15-19-19](https://user-images.githubusercontent.com/91113/92391789-8bcc7780-f11d-11ea-8ed1-6e46c4316a91.png)

xrdp log: https://gist.github.com/davidak/e2cc009b6b359e4d0ffbdb6ac09a91ab

@worldofpeace do you know how the pantheon session is started?

### Steps to reproduce

I tried this

```
  services.xrdp = {
    enable = true;
    defaultWindowManager = "gnome-session --session=pantheon";
  };
```

Also tried with these as defaultWindowManager:

- pantheon
- pantheon-session
- gnome-session

I also followed this tutorial from 2015 and got the same error: https://cant-remember-everything.blogspot.com/2015/03/enable-remote-desktop-in-elementary-os.html

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2910.42674051d12 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2910.42674051d12, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97358
