From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: don't prompt for passwords when mutableUsers = false
Date: Fri, 20 Nov 2020 17:38:29 +0000
Message-ID: <104343.r535640410@nixpkgs.nixlore.dev>
In-Reply-To: <104343@nixpkgs.nixlore.dev>
References: <104343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104343#pullrequestreview-535640410
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fine to me. I'd love if the commit message actually had a sentence about the motivation. The references are nice but having another piece of information there could be helpful while "digging through the archives".

I am uneasy approving it as I haven't tested it and apparently we have zero tests that verify that the password prompt during installation actually works. If it isn't too much to ask could you add that bit to one (some?) of the tests?
