From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 Feature freeze items
Date: Mon, 17 Aug 2020 06:38:07 +0000
Message-ID: <95475.c674690777@nixpkgs.nixlore.dev>
In-Reply-To: <95475@nixpkgs.nixlore.dev>
References: <95475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95475#issuecomment-674690777
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we release NixOS one month later? This will sync up with Ubuntu too.

I'm not sure if that's a good reason to push a date.  Unless KDE, gnome, and the other big software suites decides to align themselves for that type of schedule, then may it would make sense for us to change so we could have the "latest" going into a release.

However, it also takes time for downstream packages to fully support those versions, and it still takes time to ensure they are working as intended. It's going to be hit or miss whether a given month really affords any substantial opportunities given there's so many packages, and not everyone cares certain sets. For example, I don't use a DE, so I largely am unaffected by KDE, plasma, gnome, or other changes. 

And as @vcunat has mentioned, we have a _very_ usable "unstable" channel if people really care about having the latest and greatest.

And one thing NixOS can do which other distros usually cannot, is allow for a user to pick packages from different channels. (although, this is much more involved for a regular user)
