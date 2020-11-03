From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Tue, 03 Nov 2020 11:06:09 +0000
Message-ID: <102512.c721049795@nixpkgs.nixlore.dev>
In-Reply-To: <102512@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#issuecomment-721049795
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a system with `hardware.decklink.enable = true;` gives the following message:

```
  Checking that all programs called by relative paths in udev rules exist in /nix/store/7aa53389d52a35h5f5x79pph0qi7kchz-systemd-246.6/lib/udev... OK
  Checking that all programs called by absolute paths in udev rules exist... FAIL
  /usr/lib/blackmagic/DesktopVideo/DesktopVideoNotifier is called in udev rules but is not executable or does not exist
```
