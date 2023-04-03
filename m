From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 03 Apr 2023 09:15:10 +0000
Message-ID: <224366.c1493966467@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1493966467
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably have a release note.

Yes, see TODO. probably should have marked this as draft, sorry doing it now.

> @martinetd I haven't been following anki development very much. Is there a discussion you can link to where this is discussed by the maintainers of anki or ankisyncd?

Haven't discussed anything, the python and rust ankisyncd are reasonably compatible if up to date so it doesn't matter which we update -- but now we're updating anki itself, we definitely should update ankisyncd, and it looked like less effort to use the rust version.

(I've been using it for a few days without problems as a datapoint, the users and data was conserved coming from an up to date python ankisyncd, so not the one in nixos. I haven't tested coming from the old python version as it doesn't work with any of my anki clients... And that is a known issue afaik)

If you'd prefer updating the python version instead I'll be happy to close this :)
