From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add attrsToList
Date: Fri, 01 Sep 2023 13:30:34 +0000
Message-ID: <252771.c1702754560@nixpkgs.nixlore.dev>
In-Reply-To: <252771@nixpkgs.nixlore.dev>
References: <252771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252771#issuecomment-1702754560
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try to avoid lists, and rather try to use e.g. `concatMapAttrs`, so I don't care too much about this function, but I can see that not having it is much worse than having it despite my preferences.

Looks alright, but please add
 - tests in, e.g. in `lib/tests/misc.nix`
 - document and test which attribute item wins when we have duplicates in the list
 - document that it's the partial inverse of `listToAttrs`; partial because of the previous item
