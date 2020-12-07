From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox won't let me install add-ons. Now what?
Date: Mon, 07 Dec 2020 14:24:52 +0000
Message-ID: <105987.c739950400@nixpkgs.nixlore.dev>
In-Reply-To: <105987@nixpkgs.nixlore.dev>
References: <105987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105987#issuecomment-739950400
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, prohibiting Nix users from installing any and all add-ons with Firefox is a pretty authoritarian move. That's a controversial decision, to put it mildly, even if it hadn't resulted in everyone's installation being destroyed as an unintended consequence. I'm kinda surprised that this change got past the reviewers at all.

I agree. I also admit I misinterpreted the history of PRs, comments & reviews in https://github.com/NixOS/nixpkgs/pull/91724. It goes like this:

1. https://github.com/NixOS/nixpkgs/pull/91724#event-4066069639 was merged.
2. On the same day [@taku0 commented](https://github.com/NixOS/nixpkgs/pull/91724#issuecomment-738017791) that it's problematic that existing extensions will be removed for ever for users not aware of this change.
3. 2 Days ago the fix was merged: https://github.com/NixOS/nixpkgs/pull/105796#event-4073604843

And we have fallen right in the middle :/. Tough luck I guess for us, but indeed there is a lesson to learn.
