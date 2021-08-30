From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop takes 30s to show the main window with pipewire
Date: Mon, 30 Aug 2021 16:48:02 +0000
Message-ID: <128514.c908504506@nixpkgs.nixlore.dev>
In-Reply-To: <128514@nixpkgs.nixlore.dev>
References: <128514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128514#issuecomment-908504506
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you get some logs from pipewire, pipewire-media-session and pipewire-pulse from, when this happens? They should show up in journalctl --user.

Nothing is logged from pipewire* during the 30s of telegram-desktop startup.
The only related log is from telegram-desktop which I provided in the issue description:
```
AL lib: (EE) ALCpulseCapture_connectStream: Stream did not get ready: Timeout
```
