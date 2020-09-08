From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improved submodule `name` passing
Date: Tue, 08 Sep 2020 07:56:19 +0000
Message-ID: <97378.c688691513@nixpkgs.nixlore.dev>
In-Reply-To: <97378@nixpkgs.nixlore.dev>
References: <97378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97378#issuecomment-688691513
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks alright. I really like the "stack" approach of having the innermost name first. Perhaps this could be reflected in the name, like `nameStack`? After all the innermost thing doesn't have multiple `names` and "stack" gives a good clue.

I'm also wondering about lists. I'm not actually a big fan of those, but perhaps it's useful to include list indices in it? Not sure what the name should be in that case. `pathStack`? I guess it can be added later with a name like that if needed.
