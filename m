From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sat, 12 Mar 2022 01:29:41 +0000
Message-ID: <162063.c1065780381@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1065780381
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd honest opinion? I think this code is too complex for me to review late at night, which is where most of my time for this type of review comes from...

Looks cool, but I'd be less than honest if I didn't say I think it looks more complex than I think it should. This is mostly attributed to your monumental effort to keep backwards compatibility, though. For a module which is hardly used at all (**but should be**) is the increased code complexity worth it? :man_shrugging:

Don't let me stand in the way of anyone else who has properly reviewed clicking merge though. And to be clear - I appreciate your efforts on this. Thank you. :bow:
