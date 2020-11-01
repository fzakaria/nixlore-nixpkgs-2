From: "tsujp" <tsujp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sun, 01 Nov 2020 11:20:29 +0000
Message-ID: <102225.c720072682@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-720072682
X-GitHub-Login: tsujp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC Drew has said that the `~` is not going to change so the URL is stable (if that's what that refers to?) but as mentioned before you can host SourceHut yourself and so it could be `git.your.domain`. Perhaps an FQDN override (or something better named since `your.domain` isn't fully qualified, it's missing the `git` giving `git.your.domain`).

One more thing to note, whereas with GitHub the owner can refer to a person or org on SourceHut the discussion is ongoing on what the organisation (user group) prefix will be. Examples in the air are say `^`. So there'd need to be some distinction between an organisation-equivalent (user group) and a person (single user). Here is the discussion thread relevant to that: https://lists.sr.ht/~sircmpwn/sr.ht-discuss/%3CC0L8LGIM0C2I.3O209D1TSO6M3%40homura%3E
