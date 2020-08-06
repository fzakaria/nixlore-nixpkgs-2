From: "funketh" <funketh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord was updated and no longer works (again)
Date: Thu, 06 Aug 2020 19:23:09 +0000
Message-ID: <94806.c670146801@nixpkgs.nixlore.dev>
In-Reply-To: <94806@nixpkgs.nixlore.dev>
References: <94806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94806#issuecomment-670146801
X-GitHub-Login: funketh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xfix Yeah I definetely agree that discord is at fault here and should at least implement a grace period but I think this could be a problem that's not exclusive to discord (online games come to mind but they aren't in the repos afaik).

> Could a bot automatically update Discord versions? Sure, but there is no real value in doing so.

Well I personally find having to wait ~1h or longer every few months to use an application again quite unacceptable if its for such a trivial reason (again, definitely the fault of the developers of the program but we have to deal with it).
Also I don't see the value in a person updating discord versions.
I mean I assume the one updating it ~~simply downloads the new package and edits the hash~~, why can't a bot do that?

EDIT: there already is `nixpkgs/pkgs/applications/networking/instant-messengers/discord/update-discord.sh` which is used to update the version so what gain is there in a human running the script themselves?
