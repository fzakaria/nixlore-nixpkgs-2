From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock pam authentication is broken on non-NixOS; pam.d file isn't respected
Date: Mon, 28 Jun 2021 17:26:27 +0000
Message-ID: <128523.c869871869@nixpkgs.nixlore.dev>
In-Reply-To: <128523@nixpkgs.nixlore.dev>
References: <128523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128523#issuecomment-869871869
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no /etc/pam.d/swaylock for the Ubuntu package though.

Strange, according to https://packages.ubuntu.com/focal/amd64/swaylock/filelist it should exist. Maybe it just isn't reinstalled or there's some other issue/bug (but I guess it doesn't matter anyway).

> TBH this isn't a big deal, because most major distros have working swaylock in their repos anyway.

Ok, in that case I'll close it as there likely isn't anything that we could do in Nixpkgs apart from documenting it (we cannot suid or install to `/etc`). Feel free to reply or reopen it if there's still something to do or discuss.
