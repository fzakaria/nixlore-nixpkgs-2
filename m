From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: consistent pandoc version
Date: Thu, 14 Apr 2022 12:04:52 +0000
Message-ID: <168598.c1099115559@nixpkgs.nixlore.dev>
In-Reply-To: <168598@nixpkgs.nixlore.dev>
References: <168598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168598#issuecomment-1099115559
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ

> I like the idea of this and I can understand why we'd want this but who will remember to update the channel here when 21.11 goes EOL?

EOL is irrelevant, because this is a tag, not a channel.  It went EOL as soon as the first commit was made on top of the tag.  The point is that it doesn't matter if it's out of date, as long as it generates the correct output.  If we're missing something from a new pandoc, we can bump it.  Security issues, etc. are irrelevant because the content of the repository (i.e. pandoc's input) is already trusted by any Nixpkgs user. 

> Afaic, we are currently not pinning nixpkgs from within nixpkgs and I'd really like this to stay this way because it's very easy to forget one or two uses of the current release.

What is your proposed alternative?
