From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma Activities reset on reboot
Date: Tue, 22 Aug 2023 10:36:31 +0000
Message-ID: <250619.c1687935789@nixpkgs.nixlore.dev>
In-Reply-To: <250619@nixpkgs.nixlore.dev>
References: <250619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250619#issuecomment-1687935789
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you check if you have the files and that they are RW:
`~/.config/kactivitymanagerdrc`
`~/.local/share/kactivitymanagerd/resources/database*`

also, can you try out moving to unstable? I find it weird that it might be an error with stable release, but i have only used unstable.

also before you changing to unstable, i will try it with x11 and update this comment in a few hours, i just can't try it right now! EDIT: just tried it on X11 and everything worked properly.
