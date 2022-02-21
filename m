From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Mon, 21 Feb 2022 20:46:09 +0000
Message-ID: <160972.r889078394@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#pullrequestreview-889078394
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for your PR. I'll add some quick feedback from my side. Overall it looks good to me (and thanks for the comments regarding that trick!), just a few last nits.

First commit: I'd use `sway: Add systemdSupport and dbusSupport` or `sway: Make systemd and D-Bus optional` ("honor" seems inappropriate to me as those parameters didn't exist before). A few sentences in the body for the motivation/use-case would also be very nice and useful. I assume you're using (Free)BSD or another systemd-less OS?
Second commit: I assume it'll be squashed (otherwise it needs to be reworded).

> I also removed the -Ddefault-wallpaper=false; that is part of a separate (not yet submitted) patch to break the sway->swaybg dependency. Sorry about that.

You should submit that part with the other patch, if possible.

> Let me know if I should rebase this branch into a single commit.

Yes, that seems best to me.
