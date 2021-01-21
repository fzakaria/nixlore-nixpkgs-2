From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Thu, 21 Jan 2021 05:14:11 +0000
Message-ID: <110060.c764352776@nixpkgs.nixlore.dev>
In-Reply-To: <110060@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#issuecomment-764352776
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now if I would suggest people to sort their inputs in a PR review I would start a lot of bike sheeting with a lot of people and they would discard my reviews even more.

Nixpkgs is huge and broad. If the inputs are getting unwieldy, then you can say to sort if it improves comprehension, but I don't think this is true across the board. Also, you can convey that something is not a blocker (I usually say, I don't feel strongly about something). I think it's important for maintainers to have some "ownership" over the style of code they use. 

@SuperSandro2000 I agree it would be nice for some conventions to be well defined, but the nature of nixpkgs is that it's a "living document", in the packages it contains and the conventions it adheres to. Like @grahamc  said, this is a step in the right direction, and overall improvement.

Maybe one day we will be like elm, where the style is already determined for everyone, and adherence will be easy because any nix command will auto format your code. Until then, incremental improvement is always a good choice.
