From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add keymap support
Date: Thu, 14 Apr 2022 21:06:19 +0000
Message-ID: <168600.c1099621529@nixpkgs.nixlore.dev>
In-Reply-To: <168600@nixpkgs.nixlore.dev>
References: <168600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168600#issuecomment-1099621529
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: cannot coerce a set to a string

       at /nix/store/wm4ly5b0a6byqkbcndl8q93kxww6z0j7-source/nixos/modules/config/console.nix:156:12:

          155|         boot.initrd.systemd.storePaths = [
          156|           "${config.boot.initrd.systemd}/lib/systemd/systemd-vconsole-setup"
             |            ^
          157|           "${config.boot.initrd.systemd.package.kbd}/bin/setfont"
```
