From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Wed, 29 Dec 2021 06:14:32 +0000
Message-ID: <142860.c1002414073@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#issuecomment-1002414073
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh that is why `+` would b used, more often then one likes. For other things like for loops, `*` really would work I think this is nicer than toggling the settings, especially if functions are called in the for loop in which case we run into "dynamic scope" type problems.

Also it occurred to me this is *not* like `+` vs `*`, because it is indeed as @ncfavier said about how many different matches there are, and not how long the each match is. Guess I better pick a different token!
