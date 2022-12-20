From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord's disable breaking updates script breaks if settings.json is invalid
Date: Tue, 20 Dec 2022 04:39:48 +0000
Message-ID: <206106.c1358832255@nixpkgs.nixlore.dev>
In-Reply-To: <206106@nixpkgs.nixlore.dev>
References: <206106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206106#issuecomment-1358832255
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tangentally related: I installed discord on a new machine, and the disable breaking updates script didn't appear to have any effect until I created an empty `settings.json` containing just `{}`. There were other files in `~/.config/discord`, but not `settings.json`. Creating that would be nice.

Also, the only real indication that it was missing is that when I ran `discord` from a terminal, the first line of the output was `[Nix] settings.json doesn't yet exist, can't disable it yet`. This is quite easy to miss because it's at the top of the output, so maybe it would be good to show these errors in a `zenity` dialog or something similar.
