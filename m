From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Mon, 02 Aug 2021 01:43:10 +0000
Message-ID: <108101.c890649226@nixpkgs.nixlore.dev>
In-Reply-To: <108101@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#issuecomment-890649226
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please forgive me for coming a little late to the party.
I just gave a go at upgrading to bash5 and ran into this particular issue.
I was trying to understand the reason of existence of `consumeEntire` wouldn't something like `$(<$input)` work as well ?
(my understanding is that it just wants to read the content of the file. I don't understand what the problem with null bytes could come from)
I'm going to test running it tonight to see if it changes much.

The other solution that was mentioned in this thread is using the `-d ''`. I'm not sure how it affects the null byte problem since I don't understand it in the first place.

I understand if you are busy. No need to feel any pressure to reply to this.

Thanks for documenting this in the first place! (I was going insane through the changelogs trying to find why the behavior changed).
