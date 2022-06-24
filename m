From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {jesec,rakshasa}-rtorrent: allow passthrough of dependency.
Date: Fri, 24 Jun 2022 00:06:05 +0000
Message-ID: <178805.c1165030842@nixpkgs.nixlore.dev>
In-Reply-To: <178805@nixpkgs.nixlore.dev>
References: <178805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178805#issuecomment-1165030842
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense.

Feel free to add this to rakshasa's rTorrent as well, preferably in the same commit, just adjust the commit message accordingly. My rationale for this is that it's the exact same change, just in 2 (closely related) packages; I don't see a point in splitting it up into 2 commits. If you feel differently you can add it in a separate commit of course, that's just my 2c.

One last small nit: do you mind dropping the period from the commit message?

Thanks!
