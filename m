From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 23:39:55 +0000
Message-ID: <160145.c1040909356@nixpkgs.nixlore.dev>
In-Reply-To: <160145@nixpkgs.nixlore.dev>
References: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145#issuecomment-1040909356
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really weird.... I expected some legacy script/application to be responsible to spawning the rogue `dbus-daemon`, but I can't really make sense of this - as if there's something in your `~/.bashrc`/`~/.bash_profile` which causes `dbus-daemon` to start even though there's already the other (properly started) instance.

Does `akonadictl start` work properly, if you kill all Akonadi-related processes and this conflicting `dbus-daemon`? (Keep in mind, that this is only temporary for better understanding the situation, you might be back to square one after restarting your session).
