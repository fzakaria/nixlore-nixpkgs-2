From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Sat, 19 Mar 2022 08:16:32 +0000
Message-ID: <121015.c1072967188@nixpkgs.nixlore.dev>
In-Reply-To: <121015@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#issuecomment-1072967188
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @jtojnar Can we finish the discussion on using source links and merge this? I hope having links in the first place is undisputed, as it helps people diving into the code, and the code *is the definition* of how things work.

Calling @Ericson2314 because we looked at the PR together.

Some considerations, leading me to conclude that *permalinks are the better option*:

Pros:
- permalinks do not break
- maintenance is optional
- correctness within documentation ensured without additional cost

Con: (same as for all prose documentation)
- correctness w.r.t. release version may decay 
- have to be updated manually
  - hopefully by avid boyscout-y readers who notice a reference is old...

One could add an item to the release checklist, to go through permalinks and update them to the latest pre-release revision. That may in fact encourage people to actually look at the docs now and then and see if they still make sense. @tomberek what do you think? 

Using links to release branches or `master`...
Pro:
- points to most recent version
- may be fairly stable for many things (but we don't know)

Con:
- will break eventually
- *must* be maintained to keep correctness
