From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-control-center: 42.1 -> 42.2
Date: Sat, 28 May 2022 09:13:28 +0000
Message-ID: <175067.c1140218981@nixpkgs.nixlore.dev>
In-Reply-To: <175067@nixpkgs.nixlore.dev>
References: <175067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175067#issuecomment-1140218981
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-control-center/-/compare/42.1...42.2

```
================
Version 42.2
================

- Updated translations

Applications
- Fix Snap permissions support failing to compile
- Fix CcInfoRow having the wrong parent
- Fix crash crash when switching between two apps

Background
- Make sure the size of the light/dark previews are the same

Keyboard
- Fix crash resetting all keyboard shortcuts

Network:
- Stop freeze when closing wired connection properties with Escape

Sharing
- Fix close button on Verify Encryption dialog
- Turn off RDP gsettings key when turning off RDP

Shell
- Initialise locale early

Sound
- Update theme correctly so other apps respond to change
```

Changes look fine, looks desirable to have in 22.05 asap to me.
