From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When updating `nixpkgs-check-by-name`, it should be run on Nixpkgs
Date: Thu, 28 Sep 2023 01:49:25 +0000
Message-ID: <256789.c1738326606@nixpkgs.nixlore.dev>
In-Reply-To: <256789@nixpkgs.nixlore.dev>
References: <256789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256789#issuecomment-1738326606
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OfBorg performs checkouts all the time. I don't think this is significant.

It's not just a local checkout though, if we use derivations to run the check, then Nixpkgs also needs to be copied into the store. Should probably be fine though, other parts of Nixpkgs also copy Nixpkgs into the store.
