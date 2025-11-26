From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Wed, 26 Nov 2025 16:52:23 +0000
Message-ID: <259641.c3582245778@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3582245778
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having an issue with cosmic-comp after updating and trying to rebuild on unstable. Can't reach log in screen / cosmic greeter.
> 
> journalctl --boot=-1 -p 3 -xb:
> 
> Nov 26 07:53:54 nixos .cosmic-comp-wrapped[1432]: [EGL] 0x3008 (BAD_DISPLAY) eglCreateSync: _eglCreateSync Nov 26 07:53:49 nixos .cosmic-greeter-wrapped[1500]: failed to load user data from daemon: org.freedesktop.DBus.Error.NoReply
> 
> Using thinkpad t480.

You are experiencing this: https://github.com/NixOS/nixpkgs/issues/464392

A [fix](https://github.com/NixOS/nixpkgs/pull/464981) was already merged and it is currently on master. You can track how it travels to the channels [here](https://nixpkgs-tracker.ocfox.me/?pr=464981).
