From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM: can't launch a wayland session while using NVIDIA's proprietary driver
Date: Mon, 03 Jan 2022 16:52:06 +0000
Message-ID: <153355.c1004221082@nixpkgs.nixlore.dev>
In-Reply-To: <153355@nixpkgs.nixlore.dev>
References: <153355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153355#issuecomment-1004221082
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here they are :
```console
-- Boot 79a594a1c3b0407f9ce26d429c94ed7c --
Jan 03 17:48:47 astronaut systemd[1]: Starting X11 Server...
Jan 03 17:48:47 astronaut systemd[1]: Started X11 Server.
Jan 03 17:48:48 astronaut gdm[1742]: Gdm: GdmDisplay: Session never registered, failing
Jan 03 17:48:48 astronaut gdm[1742]: Gdm: Child process -1763 was already dead.
Jan 03 17:48:48 astronaut gdm[1742]: Gdm: GdmDisplay: Session never registered, failing
Jan 03 17:48:48 astronaut gdm[1742]: Gdm: Child process -1763 was already dead.
Jan 03 17:48:57 astronaut gdm-password][2364]: gkr-pam: unable to locate daemon control file
Jan 03 17:48:57 astronaut gdm-password][2364]: gkr-pam: stashed password to try later in open session
Jan 03 17:48:57 astronaut gdm-password][2364]: pam_unix(gdm-password:session): session opened for user wyndon(uid=1000) by (uid=0)
Jan 03 17:48:57 astronaut gdm-password][2364]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Jan 03 17:49:04 astronaut gdm[1742]: Gdm: Child process -1805 was already dead.
```
I guess the lines `Gdm: GdmDisplay: Session never registered, failing` are relevant.
