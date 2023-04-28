From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arianna: init at 1.0.0
Date: Fri, 28 Apr 2023 14:08:33 +0000
Message-ID: <226105.c1527626265@nixpkgs.nixlore.dev>
In-Reply-To: <226105@nixpkgs.nixlore.dev>
References: <226105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226105#issuecomment-1527626265
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I forgot to check for existing pull requests before creating my own. Mine doesn't have `wrapGAppsHook`. Do you think it should have it? Also, mine fetches the sources from invent.kde.org gitlab instead of using the KDE mirror.

I also had an issue with it writing and reading the cover cache at first. Works now, though I'm not sure if it was solved by adding a missing dependency or whether there might be an upstream bug where it doesn't create the cache directory until later than it should do.

If you have time, it would be helpful if you can test my PR and check whether it suffers from any of the issues discussed in this one.

Feel free to add yourself to maintainers on my version if you like.
