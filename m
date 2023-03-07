From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hugin crashes
Date: Tue, 07 Mar 2023 11:17:48 +0000
Message-ID: <218452.c1457992366@nixpkgs.nixlore.dev>
In-Reply-To: <218452@nixpkgs.nixlore.dev>
References: <218452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218452#issuecomment-1457992366
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for the reply.

I can confirm that installing hugin from unstable does not complain about addr2line and also does not crash.
Would be good to backport.

EDIT: until I click on "Load Images..." at which stage it crashes again with
```
hugin:93422): GLib-GIO-ERROR **: 16:48:31.385: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  hugin
```
I have gsettings-desktop-schemas in my config but from stable channel

EDIT2: I also have gnome.nixos-gsettings-overrides installed
I'm on KDE
