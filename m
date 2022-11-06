From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Sun, 06 Nov 2022 16:18:37 +0000
Message-ID: <199363.c1304836870@nixpkgs.nixlore.dev>
In-Reply-To: <199363@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#issuecomment-1304836870
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > more advanced systems would have to re-parse examples.
> 
> What do you have in mind?

you know the kind of example boxes multi-language frameworks tend to have, with one example in many different languages? that kind of thing. it's sufficiently out there to not optimize for, and less fancy but more useful things like syntax highlighting or crosslinking between options don't work with literal examples anyway, so those have to be reparsed no matter what.
