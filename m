From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KMail Renders Blank Messages
Date: Sat, 22 Oct 2022 17:36:31 +0000
Message-ID: <160599.c1287864793@nixpkgs.nixlore.dev>
In-Reply-To: <160599@nixpkgs.nixlore.dev>
References: <160599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160599#issuecomment-1287864793
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where do you put the env var? I have it in `~/.profile` and `~/.bashrc` contains `source .profile`, but when starting KMail from the task manager it still shows the bug, while it works fine when started from a terminal. The same when placing `QT_WEBENGINE_DISABLE_WAYLAND_WORKAROUND=1` in `~/.config/environment.d/99-kdebug446104.conf` (cf. `environment.d(5)`), removing the lines from `~/.bashrc` and `~/.profile`, logging out and logging back in: It works fine from the terminal, but not from KDE Plasma's task manager.
